From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD AMF(AMD Media Framework)
Date: Mon, 05 Dec 2022 07:38:41 +0000
Message-ID: <204502.c1336871844@nixpkgs.nixlore.dev>
In-Reply-To: <204502@nixpkgs.nixlore.dev>
References: <204502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204502#issuecomment-1336871844
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need amf only for obs because ffmpeg works great with h264/h265 vaapi encoding. The problem is basically is that obs doesn't allows me to encode the video with those video codecs with custom ffmpeg output, i'm always getting errors obs failed to open those video codecs.
My gpu is capable of encoding h264_vaapi/hevc_vaapi which standalone ffmpeg just shows that everything is working correctly.
But i cannot capture my screen through pipewire with just ffmpeg. And the reason why i need custom ffmpeg output in obs is that i need loseless audio encoders(flac, wav).
That's why it's probably easier to just request a packaging of AMF
