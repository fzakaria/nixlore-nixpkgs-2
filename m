From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 24 Jun 2021 09:14:22 +0000
Message-ID: <102547.c867477338@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-867477338
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only feature I miss after migrating from PulseAudio to PipeWire is a system-wide service.  The system-wide service of PipeWire is disabled by default.  It can be enabled by setting the flag "-Dsystemd-system-service=enabled".

System-wide service is a rare use case.  But some people may consider it necessary.  It would be nice if a system-wide service option is provided by the `services.pipewire` module.
