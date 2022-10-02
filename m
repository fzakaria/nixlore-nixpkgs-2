From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Sun, 02 Oct 2022 15:30:23 +0000
Message-ID: <193920.c1264670125@nixpkgs.nixlore.dev>
In-Reply-To: <193920@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#issuecomment-1264670125
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
GLib-GIO-ERROR **: No GSettings schemas are installed on the system
```
when trying to select a folder. This is same as another java application I added at #193698.

Try adding this:
`buildInputs = [ (lib.getLib dconf) ];`

you need to squash of course
