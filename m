From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Wed, 16 Dec 2020 10:17:54 +0000
Message-ID: <107017.c746042069@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-746042069
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, works fine for me
```bash
$ git switch --detach 77b7d8b
HEAD is now at 77b7d8b4d68 Merge pull request #106999 from TimothyKlim/master
$ nix-build . -A amdvlk
/nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6
```

My hash is different from yours, do you have any other changes applied?

**Edit:** Hydra succeeds and also gets the `xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6` hash: https://hydra.nixos.org/build/132986170#tabs-details

(cc @danieldk)
