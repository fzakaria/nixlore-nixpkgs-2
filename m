From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: no playback
Date: Thu, 04 Mar 2021 11:22:36 +0000
Message-ID: <114963.c790542423@nixpkgs.nixlore.dev>
In-Reply-To: <114963@nixpkgs.nixlore.dev>
References: <114963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114963#issuecomment-790542423
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I figured it out; it was because Pulseaudio was running as root rather than as my own user. Still… This shouldn’t happen and I’ve never encountered an app that struggled with this.
