From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epiphany: cant play videos
Date: Sun, 26 Mar 2023 23:43:39 +0000
Message-ID: <221102.c1484277523@nixpkgs.nixlore.dev>
In-Reply-To: <221102@nixpkgs.nixlore.dev>
References: <221102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221102#issuecomment-1484277523
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check the environment variables

`GST_PLUGIN_SYSTEM_PATH_1_0=/nix/store/ha7ch8yvf8vnskvpmzbjlbcy2pfyjs9m-gst-plugins-base-1.20.3/lib/gstreamer-1.0:/nix/store/jhps7krca8gvvrwv0dsk82jlflm5pz84-gst-plugins-base-1.20.3/lib/gstreamer-1.0:/nix/store/pdvly0xsq1s8375y234r25j4211gzm6k-gst-plugins-good-1.20.3/lib/gstreamer-1.0:/nix/store/a89vsqlscrqk9y3axjn2qffp69s9zdi6-gst-plugins-good-1.20.3/lib/gstreamer-1.0:/nix/store/59dsxx78bigjdqyrgnchv94vgajkxzss-gst-plugins-bad-1.20.3/lib/gstreamer-1.0:/nix/store/g8wi7v1kf7c5qap44qwzclyfpqn33pql-gst-plugins-bad-1.20.3/lib/gstreamer-1.0:/nix/store/06hr2k9shx38d2al4kyd2ahpqai508sm-gst-plugins-ugly-1.20.3/lib/gstreamer-1.0:/nix/store/5795paz1m7vb867arfxf0q0jddx4c2vn-gst-plugins-ugly-1.20.3/lib/gstreamer-1.0:/nix/store/aqn4ac2qbmmzqmhlcp2ahkhgnyqhs7d3-gst-libav-1.20.3/lib/gstreamer-1.0:/nix/store/6h5i6cfh3vf1m5whxambqg9931ph3xws-gst-libav-1.20.3/lib/gstreamer-1.0:/nix/store/yn7j91nlgjm2mh82dqdda6vja8fcql6l-gstreamer-vaapi-1.20.3/lib/gstreamer-1.0:/nix/store/gcz29pc69viakn8xjjmwflbq060xx8hy-gstreamer-vaapi-1.20.3/lib/gstreamer-1.0`

> Get some logs

[gst.log](https://github.com/NixOS/nixpkgs/files/11073368/gst.log)

> in a shell try to play the test videos

I tried the highest resolutions and they all work fine.
