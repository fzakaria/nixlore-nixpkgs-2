From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: libs to enable wayland native
Date: Thu, 01 Sep 2022 10:06:19 +0000
Message-ID: <160234.c1234054901@nixpkgs.nixlore.dev>
In-Reply-To: <160234@nixpkgs.nixlore.dev>
References: <160234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160234#issuecomment-1234054901
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this related to this activities, but just in case..
```
❯❯❯❯ vivaldi
[262616:262616:0901/120028.077757:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262616:262616:0901/120028.078708:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262682:262682:0901/120028.141825:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262682:262682:0901/120028.143074:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262704:262704:0901/120028.198485:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262704:262704:0901/120028.199535:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262729:262729:0901/120028.219852:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262729:262729:0901/120028.220849:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262750:262750:0901/120028.236317:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262750:262750:0901/120028.237313:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262777:262777:0901/120028.252366:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262777:262777:0901/120028.253371:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262785:262785:0901/120028.260714:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262785:262785:0901/120028.261756:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262792:262792:0901/120028.268892:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/6q7f1arn02xy7da74ppc6hjgxkv8mn5d-vivaldi-5.4.2753.37-1/op
ivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
[262792:262792:0901/120028.269892:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[262799:262799:0901/120028.276324:ERROR:gpu_init.cc(486)] Passthrough is not supported, GL is disabled, ANGLE is
[262579:262579:0901/120029.818610:ERROR:CONSOLE(0)] "Uncaught (in promise) Error: A listener indicated an asynchronous response by returning true, but the
ssage channel closed before a response was received", source: chrome-extension://mpognobbkildjkofajifpdfhcoklimli/browser.html (0)
[262579:262579:0901/120029.959896:ERROR:CONSOLE(0)] "Uncaught (in promise) Error: A listener indicated an asynchronous response by returning true, but the
ssage channel closed before a response was received", source: chrome-extension://mpognobbkildjkofajifpdfhcoklimli/browser.html (0)
```
Vivaldi	5.4.2753.37 (Stable channel) stable (64-bit) 
Revision	afc102add9800804fc6b151cdb0e28ff64064e2c
OS	Linux
JavaScript	V8 10.4.132.22

![image](https://user-images.githubusercontent.com/118860/187889166-207e1fcd-df92-4c56-8602-65681766c34d.png)
