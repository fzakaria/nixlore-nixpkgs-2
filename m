From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 14:47:03 +0000
Message-ID: <158486.c1104021095@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1104021095
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I see `apptainer.conf` has a path to `nvidia-docker-cli`, but it also has `use nvidia-container-cli = no`. In the end I get

```
WARNING: Could not find any nv files on this host!
WARNING: Could not find any nv libraries on this host!
```

...from `singularity run --nv`
