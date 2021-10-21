From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2021.9.3 -> 2021.10.0
Date: Thu, 21 Oct 2021 06:47:27 +0000
Message-ID: <142409.r785269632@nixpkgs.nixlore.dev>
In-Reply-To: <142409@nixpkgs.nixlore.dev>
References: <142409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142409#pullrequestreview-785269632
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/142409#issuecomment-948303335)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-142409]$ ./results/esphome/bin/esphome wizard test.yaml
Hi there!
[...]
(password): test

DONE! I've now written a new configuration file to test.yaml

Next steps:
  > Check your Home Assistant "integrations" screen. If all goes well, you should see your ESP being discovered automatically.
  > Then follow the rest of the getting started guide:
  > https://esphome.io/guides/getting_started_command_line.html

```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
