From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with rtkit daemon
Date: Wed, 08 Jun 2022 05:11:08 +0000
Message-ID: <176800.c1149469231@nixpkgs.nixlore.dev>
In-Reply-To: <176800@nixpkgs.nixlore.dev>
References: <176800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176800#issuecomment-1149469231
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everything works on the old configuration, how can I compare configurations?


Take a look at https://gitlab.com/khumba/nvd for that.

You are using `security.rtkit.enable = true;` in your config ? Also, you are using Pulseaudio or Pipewire?
