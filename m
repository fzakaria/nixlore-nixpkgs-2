From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 15 Feb 2021 12:27:49 +0000
Message-ID: <102547.c779191127@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-779191127
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Ignore the PipeWire implementation" sounds fishy. A patchbay should still show the app and what it is connected to. On the other hand the default routes in pipewire sometimes don't "stick" like you'd expect them to as it tries very hard to put them back to the output they were connected to previously. Try stopping the pipewire service, deleting `~/.config/pipewire-media-session/restore-stream` and restarting the service.
