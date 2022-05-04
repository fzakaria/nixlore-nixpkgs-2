From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 17:58:31 +0000
Message-ID: <137232.c1117643051@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1117643051
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaen 

I tested your diff from here directly and the new brave-1.38.111 branch. both did not work :(


as more info, in the terminal, brave also complains:
```
[10445:10445:0504/185538.960769:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[10445:10445:0504/185538.961822:ERROR:viz_main_impl.cc(185)] Exiting GPU process due to errors during initialization
[10406:10406:0504/185538.974423:ERROR:profile_attributes_storage.cc(848)] Failed to PNG encode the image.
[10406:10406:0504/185538.974450:ERROR:profile_attributes_storage.cc(848)] Failed to PNG encode the image.
[10406:10406:0504/185538.974459:ERROR:profile_attributes_storage.cc(848)] Failed to PNG encode the image.
[10462:10462:0504/185538.979591:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[10462:10462:0504/185538.980913:ERROR:viz_main_impl.cc(185)] Exiting GPU process due to errors during initialization
[10520:10520:0504/185539.038538:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[10520:10520:0504/185539.039535:ERROR:viz_main_impl.cc(185)] Exiting GPU process due to errors during initialization
[10528:10528:0504/185539.051423:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[10528:10528:0504/185539.052313:ERROR:viz_main_impl.cc(185)] Exiting GPU process due to errors during initialization
[10536:10536:0504/185539.056579:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[10536:10536:0504/185539.057413:ERROR:viz_main_impl.cc(185)] Exiting GPU process due to errors during initialization
```
