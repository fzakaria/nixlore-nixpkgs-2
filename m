From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Tue, 07 Mar 2023 16:54:30 +0000
Message-ID: <219104.c1458507483@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1458507483
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I guess we keep looking. Can you also `gist` the full `nix log ...`?

For what it's worth, here's how I do the comparison, since I don't know better.
I strip the dates from the upstream to match formatting, like so: https://gist.github.com/SomeoneSerge/5f3b78a5a10abadd54c9cff7bbd4890e
Then I use nvim's diffsplit:

```console
❯ unzip 5f3b78a5a10abadd54c9cff7bbd4890e-f2d146ce3977933be3ecef280ef0b6a1015d52dd.zip
❯ nvim -O 5f3b78a5a10abadd54c9cff7bbd4890e-f2d146ce3977933be3ecef280ef0b6a1015d52dd/*
:diffthis
C-w l
:diffthis
```
