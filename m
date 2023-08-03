From: "RageKnify" <RageKnify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd module notification emails end up in spam
Date: Thu, 03 Aug 2023 17:01:53 +0000
Message-ID: <192147.c1664331041@nixpkgs.nixlore.dev>
In-Reply-To: <192147@nixpkgs.nixlore.dev>
References: <192147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192147#issuecomment-1664331041
X-GitHub-Login: RageKnify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmplt can I open a PR changing the line in question to:
```
To: ${nm.recipient}
```
? I have tested it locally and it did fix the problem improving the score given by `rspamd`
