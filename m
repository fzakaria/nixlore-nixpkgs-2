From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 10 Aug 2021 11:23:29 +0000
Message-ID: <102547.c895948465@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-895948465
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You *can* use pw-cli, but you need to remember the id of the object, and edit the properties manually, so it's not very convenient. WirePlumber has a tool called wp-ctl that lets you adjust the volume, and otherwise I believe you're supposed to use pactl or another existing tool.

[The PipeWire wiki section on changing the volume](https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Migrate-PulseAudio#sink-inputsource-output-volumemute)
