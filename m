From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Mon, 11 Jan 2021 02:14:24 +0000
Message-ID: <108738.c757590652@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#issuecomment-757590652
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde It looks like ajour uses [log-panics](https://docs.rs/log-panics/2.0.0/log_panics/) to capture panic messages to a log file. Looking through the source, it seems like it should be writing them to `~/.config/ajour/ajour.log`. Hopefully that could help narrow down the cause.
