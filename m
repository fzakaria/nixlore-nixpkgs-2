From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-cursed: 0.7.1 -> 0.7.2
Date: Sat, 22 Oct 2022 08:22:53 +0000
Message-ID: <196401.c1287675068@nixpkgs.nixlore.dev>
In-Reply-To: <196401@nixpkgs.nixlore.dev>
References: <196401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196401#issuecomment-1287675068
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/adbenitez/deltachat-cursed/releases/tag/v0.7.2

when using 0.7.2 instead of the commit, I have the following issue. Any idea why? I suppose another package need to be updated, but it seems deltachat components are scattered across a few places and I don't know how they articulate.

```
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./deltachat_cursed-0.7.2-py3-none-any.whl
       > Requirement already satisfied: urwid-readline>=0.13 in /nix/store/17k9pv2rcs4vxs6c7zgk31m6rbfwrznx-python3.10-urwid_readline-0.13/lib/python3.10/site-packages (from deltachat-cursed==0.7.2) (0.13)
       > Requirement already satisfied: urwid>=2.1.2 in /nix/store/6z0i4fvl24l9zc1ap7i6f0wlg2apfp5n-python3.10-urwid-2.1.2/lib/python3.10/site-packages (from deltachat-cursed==0.7.2) (2.1.2)
       > Requirement already satisfied: notify-py>=0.3.3 in /nix/store/vrmj7a6n3qfyp0rcg8cfhw7vfpy131da-python3.10-notify-py-0.3.3/lib/python3.10/site-packages (from deltachat-cursed==0.7.2) (0.3.3)
       > Requirement already satisfied: emoji>=2.0.0 in /nix/store/djhzlhsqrwwa4ncal1fsd2jwqq74dqn1-python3.10-emoji-2.1.0/lib/python3.10/site-packages (from deltachat-cursed==0.7.2) (2.1.0)
       > ERROR: Could not find a version that satisfies the requirement deltachat>=1.97.0 (from deltachat-cursed) (from versions: none)
       > ERROR: No matching distribution found for deltachat>=1.97.0
```
