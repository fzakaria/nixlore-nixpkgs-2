From: "stuv" <stuv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd: keyd-application-mapper not working from nix settings.
Date: Tue, 04 Jul 2023 21:32:19 +0000
Message-ID: <241557.c1620768410@nixpkgs.nixlore.dev>
In-Reply-To: <241557@nixpkgs.nixlore.dev>
References: <241557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241557#issuecomment-1620768410
X-GitHub-Login: stuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: It doesn't seem to be that the my test line works:

```
main = {
  f9 = "command(echo 'test'>>/home/stuv/test.nix)";
};
```

there is nothing being added to the file, so maybe it doesn't have the right privileges to issue a command?

I am mostly trying to see if i can use this program, keyd, to set the brightness in the VT.
