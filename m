From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseeffects: 4.8.4 -> 5.0.0, pulseeffects-legacy: init at 4.8.4
Date: Tue, 09 Feb 2021 23:31:54 +0000
Message-ID: <112591.c776316140@nixpkgs.nixlore.dev>
In-Reply-To: <112591@nixpkgs.nixlore.dev>
References: <112591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112591#issuecomment-776316140
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this still need `gst-plugins-good` now that it switched from `pulsesrc` to `pipewiresrc`? Could you try to remove it, test pulseeffects and check the output in the terminal for any messages about missing GStreamer elements?

Still produces an error, although in slightly different form:
```
(pulseeffects:5480): glibmm-ERROR **: 06:28:23.639:
unhandled exception (type std::exception) in signal handler:
what: soe: Failed to get required plugin: spectrum

Trace/breakpoint trap (core dumped)
```
