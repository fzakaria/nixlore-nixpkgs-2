From: "e-struct" <e-struct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linphone: call recording does not work
Date: Mon, 28 Aug 2023 08:41:25 +0000
Message-ID: <219551.c1695283226@nixpkgs.nixlore.dev>
In-Reply-To: <219551@nixpkgs.nixlore.dev>
References: <219551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219551#issuecomment-1695283226
X-GitHub-Login: e-struct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue on Ubuntu:
Desktop  - Qt5.15.3
Core 4.4.21
Linux 5.15.0-79-generic #86-Ubuntu SMP Mon Jul 10 16:07:21 UTC 2023 x86_64 x86_64 x86_64 GNU/Linux


Log excerpt:
2023-08-28 10:23:31:108 [linphone/mediastreamer] MESSAGE MSAudioMixer [0x5592ee4e8910] is entering bypass mode.
2023-08-28 10:23:31:136 [linphone/qt] MESSAGE QT: components/call/CallModel.cpp:244: "Start recording call:" CallModel(0x7f37780094e0)
2023-08-28 10:23:31:136 [linphone/mediastreamer] ERROR Cannot record in mkv format, not supported in this build.
2023-08-28 10:23:31:139 [linphone/mediastreamer] MESSAGE Stun packet sent on rtcp for session [0x5592ef0ba190]
2023-08-28 10:23:31:251 [linphone/belle-sip] MESSAGE channel [0x5592ed4ad2e0]: keep alive sent to [UDP://sip5.ovh.fr:5060]
2023-08-28 10:23:31:638 [linphone/mediastreamer] MESSAGE Stun packet sent on rtcp for session [0x5592ef0ba190]
2023-08-28 10:23:31:911 [linphone/liblinphone] MESSAGE Bandwidth usage for CallSession [0x5592eee77a40]:
	Stream #0 (audio) | cpu: 4.10% | RTP : [d=79.14,u=79.95] RTCP: [d=0.00,u=0.77]  (kbits/sec)

Looks like mkv format not available. Not sure if another can be chosen.
