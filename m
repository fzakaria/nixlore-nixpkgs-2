From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Mon, 10 Apr 2023 17:09:04 +0000
Message-ID: <225292.c1502071177@nixpkgs.nixlore.dev>
In-Reply-To: <225292@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#issuecomment-1502071177
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good news: Yay, "Intel MIPI camera" webcam in firefox. I see and image, it looks fine and is very snappy.

The bad news: The image froze after ten-ish seconds.

However, the log below seems unrelated.

```
[   53.338205] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[   53.338209] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[   53.339868] intel-ipu6-isys intel-ipu6-isys0: stream on ov2740 14-0036
[   53.466542] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Multiple packet header errors detected
[   53.466549] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Payload checksum (CRC) error
[   53.466550] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame long packet discarded
[   53.687631] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Single packet header error corrected
[   53.687638] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Multiple packet header errors detected
[   53.687639] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Payload checksum (CRC) error
[   53.687641] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Frame sync error
[   53.687642] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame short packet discarded
[   53.687643] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame long packet discarded
[   71.067782] intel-ipu6-isys intel-ipu6-isys0: stream off ov2740 14-0036
```
