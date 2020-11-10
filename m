From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gst-plugins-bad does not build on Darwin
Date: Tue, 10 Nov 2020 12:36:50 +0000
Message-ID: <103274.c724675080@nixpkgs.nixlore.dev>
In-Reply-To: <103274@nixpkgs.nixlore.dev>
References: <103274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103274#issuecomment-724675080
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line producing the error: https://github.com/mesonbuild/meson/blob/1dfaccfd9129aa4ac24b46f0a9490b19ae59adc0/mesonbuild/compilers/mixins/clike.py#L323

I do not have access to Darwin, could you share the contents of `build/meson-logs/meson-log.txt` in the build directory (build with `nix-build -K`)? cc @SuperSandro2000
