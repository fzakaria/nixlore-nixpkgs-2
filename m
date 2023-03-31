From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_firefox-unwrapped:_disable_lto,_crashreporter_a?= =?utf-8?q?nd_webrtc_support_on_R=E2=80=A6?=
Date: Fri, 31 Mar 2023 00:12:09 +0000
Message-ID: <223921.c1491121868@nixpkgs.nixlore.dev>
In-Reply-To: <223921@nixpkgs.nixlore.dev>
References: <223921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223921#issuecomment-1491121868
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crashreporter:
```
/build/firefox-111.0.1/toolkit/crashreporter/breakpad-client/linux/dump_writer_common/raw_context_cpu.h:48:2: error: "This code has not been ported to your platform yet."
```
webrtc:
```
/build/firefox-111.0.1/third_party/libwebrtc/api/audio_codecs/isac/audio_encoder_isac.h:19:2: error: "Must choose either fix or float"
```
