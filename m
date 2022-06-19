From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add opencl
Date: Sun, 19 Jun 2022 21:33:24 +0000
Message-ID: <177438.c1159814341@nixpkgs.nixlore.dev>
In-Reply-To: <177438@nixpkgs.nixlore.dev>
References: <177438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177438#issuecomment-1159814341
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `olive-editor` is currently also failing on `master`, `x86_64-linux`, albeit seemingly due to different reasons. https://hydra.nixos.org/build/180812816

I do not own a Darwin machine so I can not help out much :slightly_frowning_face: The symbols seem to be there, but again, this is not Darwin:

```console
$ nm result/lib/libavcodec.so | grep -e avcodec_find_encoder -e avcodec_flush_buffers -e avcodec_receive_packet -e avcodec_send_frame
  17e780 T avcodec_find_encoder
  17e8c0 T avcodec_find_encoder_by_name
  1b2d70 T avcodec_flush_buffers
  2b8670 T avcodec_receive_packet
  2b83a0 T avcodec_send_frame
```
