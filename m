From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: working directory out of memory
Date: Sun, 04 Dec 2022 23:34:09 +0000
Message-ID: <204503.c1336550570@nixpkgs.nixlore.dev>
In-Reply-To: <204503@nixpkgs.nixlore.dev>
References: <204503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204503#issuecomment-1336550570
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also experienced issues with no space left on `/run`. So far, however, increasing its size did the job.

Nevertheless, I'd also appreciate the option to use another filesystem for the runtime directory. We won't be able to use systemd for that as it demands a `tmpfs`-like filesystem for the runtime directory.
