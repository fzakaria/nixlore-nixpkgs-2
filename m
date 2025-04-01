From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD AMF(AMD Media Framework)
Date: Tue, 01 Apr 2025 22:18:29 +0000
Message-ID: <204502.c2770812272@nixpkgs.nixlore.dev>
In-Reply-To: <204502@nixpkgs.nixlore.dev>
References: <204502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204502#issuecomment-2770812272
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashuramaruzxc I'd be interested in seeing how that would work.

ffmpeg amf encoding can still work without a rebuild if I unset `AMD_VULKAN_ICD` in the shell with amdvlk still installed, but no combination of packages or variables seemed to make a difference in OBS which is mostly what is confusing me.
