From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Mon, 12 Sep 2022 03:25:41 +0000
Message-ID: <190105.c1243173811@nixpkgs.nixlore.dev>
In-Reply-To: <190105@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#issuecomment-1243173811
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Ha. Sorry for the misunderstanding! Yes, that's certainly possible, and there's actually even a `git p4` command that can bridge the two.

Edit: If you have the `p4` command installed, then you can do:

```
$ P4PORT=public.perforce.com:1666 P4USER=guest git p4 clone //guest/perforce_software/jam/src/...@all --destination jam
```
