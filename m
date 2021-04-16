From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tts: 0.0.9 -> 0.0.11
Date: Fri, 16 Apr 2021 07:42:00 +0000
Message-ID: <119501.c820984755@nixpkgs.nixlore.dev>
In-Reply-To: <119501@nixpkgs.nixlore.dev>
References: <119501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119501#issuecomment-820984755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this version like this:

```
$ tts-server --model_name tts_models/en/ljspeech/tacotron2-DDC --vocoder_name vocoder_models/en/ljspeech/hifigan_v2
```

It is slower but with better quality.
