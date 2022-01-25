From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify RFC42 settings declarations using circular programs
Date: Tue, 25 Jan 2022 00:23:08 +0000
Message-ID: <144216.c1020683483@nixpkgs.nixlore.dev>
In-Reply-To: <144216@nixpkgs.nixlore.dev>
References: <144216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144216#issuecomment-1020683483
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could even be shortned to
```nix
{
  imports=[(mkSettingsModule settingsFormat ["services" "foo"]  "bla.json")];
}
```
for the common case of options called `enable` and `settings`
