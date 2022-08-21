From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gzdoom (4.7.1) doesn't run due to kdialog error
Date: Sun, 21 Aug 2022 10:27:53 +0000
Message-ID: <154918.c1221517828@nixpkgs.nixlore.dev>
In-Reply-To: <154918@nixpkgs.nixlore.dev>
References: <154918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154918#issuecomment-1221517828
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SaltyKitkat I couldn't find your branch, so I reconstructed a commit from your comment and submitted a PR.

The fix seems to work, but the game I'm trying it on does not, so I cannot say for sure everything is good. (Though I believe that's a different issue.)

For the impatient, you should now be able to run gzdoom with (if you have flakes enabled):

``` sh
nix shell github:ThibaultLemaire/nixpkgs/fix-gzdoom-kdialog-not-found#gzdoom
```
