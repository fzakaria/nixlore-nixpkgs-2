From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: 1.0.0 -> 1.1.0
Date: Wed, 02 Nov 2022 17:04:22 +0000
Message-ID: <191550.c1300923523@nixpkgs.nixlore.dev>
In-Reply-To: <191550@nixpkgs.nixlore.dev>
References: <191550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191550#issuecomment-1300923523
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me works with:
```
environment.systemPackages = with pkgs; [
  searx uwsgi
];
```
