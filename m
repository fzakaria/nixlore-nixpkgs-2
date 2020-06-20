From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sat, 20 Jun 2020 20:31:42 +0000
Message-ID: <89806.c647042461@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647042461
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recommend to checkout another nixpkgs. How about something like this:

```
$ git remote add ma27 git@github.com:Ma27/nixpkgs
$ git fetch ma27
$ git checkout ma27/citrix_workspace
$ nix-build -A citrix_workspace
```
