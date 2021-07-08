From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects,easyeffects: 5.0.3 -> 6.0.0
Date: Thu, 08 Jul 2021 00:41:27 +0000
Message-ID: <129564.c876028315@nixpkgs.nixlore.dev>
In-Reply-To: <129564@nixpkgs.nixlore.dev>
References: <129564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129564#issuecomment-876028315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I start this, I see the following in the console:

```
(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.314: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/BassEnhancer

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.326: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/compressor_stereo

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.350: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Deesser

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.355: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/comp_delay_x2_stereo

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.366: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/para_equalizer_x32_lr

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.370: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Exciter

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.374: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Filter

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.379: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Gate

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.383: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Limiter

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.387: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/loud_comp_stereo

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.395: lv2_wrapper: Could not find the plugin: urn:zamaudio:ZaMaximX2

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.400: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/MultibandCompressor

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.404: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/MultibandGate

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.416: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Reverb

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.438: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/StereoTools

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.462: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/BassEnhancer

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.467: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/compressor_stereo

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.484: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Deesser

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.489: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/comp_delay_x2_stereo

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.500: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/para_equalizer_x32_lr

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.505: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Exciter

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.509: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Filter

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.513: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Gate

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.517: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Limiter

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.522: lv2_wrapper: Could not find the plugin: http://lsp-plug.in/plugins/lv2/loud_comp_stereo

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.526: lv2_wrapper: Could not find the plugin: urn:zamaudio:ZaMaximX2

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.533: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/MultibandCompressor

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.537: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/MultibandGate

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.560: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/Reverb

(easyeffects:1378817): easyeffects-WARNING **: 02:40:51.574: lv2_wrapper: Could not find the plugin: http://calf.sourceforge.net/plugins/StereoTools


```
