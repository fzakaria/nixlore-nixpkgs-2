From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 02 Feb 2021 22:57:22 +0000
Message-ID: <102547.c772072055@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-772072055
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears briefly (as "chromium"), but disappears after a few seconds. The weird thing is I can make a test call which start playing the ringtone (which works) and when the other end accepts the call, it gives me a notification there is no speaker detected... (without any sound).

This is how it looks in patchage (after enabling jack and rebooting). The connection from `chromium` is the ringtone playing.
![image](https://user-images.githubusercontent.com/3226995/106673725-5a63b500-65b2-11eb-9aa6-8ed9cd6212da.png)

Connecting the `Skype` output channels to playback results in my microphone input going to my headphone output.

I'll try to find out how teams performs its audio discovery...
