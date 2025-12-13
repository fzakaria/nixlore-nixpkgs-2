From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 13 Dec 2025 13:54:41 +0000
Message-ID: <225743.c3649455347@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3649455347
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Thank you for the instructions. I guess I should be able to test it with this as well.
> > 
> > 
> > Unfortunately I can't test it because I can't get past this issue: [#469034](https://github.com/NixOS/nixpkgs/issues/469034) I will see if I can remove it.
> 
> The same counts for me

I was able to get going again buy removing the `bottles` package.
In case you don't know you can use: `nix-store --query --referrers //nix/store/g7firagbs8kjgyqlx31h4ricapgcql1l-gtksourceview-5.18.0.drv` to see what depends on it and remove that package if possible.

Edit: Still compiling here 😅
