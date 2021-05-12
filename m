From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: added sound.hdaJackRetask option
Date: Wed, 12 May 2021 12:46:47 +0000
Message-ID: <122497.c839742943@nixpkgs.nixlore.dev>
In-Reply-To: <122497@nixpkgs.nixlore.dev>
References: <122497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122497#issuecomment-839742943
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not for a specific sound card, there are many guides on the internet about hdajackretask that would not work on NixOS as it requires write access to `/lib`.

In essence is for all sound cards requring hdajackretask.

Also, why the objection to doing it as a systemd service?
