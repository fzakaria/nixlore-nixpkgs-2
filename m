From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.dvipng: refactor gs hardcoding, add a test for it
Date: Fri, 19 Mar 2021 01:27:24 +0000
Message-ID: <116808.c802442774@nixpkgs.nixlore.dev>
In-Reply-To: <116808@nixpkgs.nixlore.dev>
References: <116808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116808#issuecomment-802442774
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116808` at 6829f9e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  12 packages skipped due to time constraints:

- apostrophe
- asciidoc-full-with-plugins
- ccacheStdenv
- ccacheWrapper
- gnomeExtensions.easyScreenCast
- manim
- ne
- nuweb
- pantheon.elementary-session-settings
- texlive.combined.scheme-full
- ...

  19 packages built successfully:

- adapta-gtk-theme <https://gist.github.com/9881049d46fccaa3358d62b19a759db2>
- asciidoc-full <https://gist.github.com/2c8344979fd341a7b64bdbc567aa97f6>
- btrbk <https://gist.github.com/8b691d97454766591713daa943cbe449>
- ccache <https://gist.github.com/0b00a18cac096b53ab3f5064020710dc>
- chrome-gnome-shell <https://gist.github.com/b0c2ba27a9507cd01244b923533e36b9>
- clevis <https://gist.github.com/39fbd676a2e93f91a9f91408746d283c>
- disorderfs <https://gist.github.com/3604d40e6eb7bb03bcac004ff76ddbe7>
- gnome3.gnome-session <https://gist.github.com/65a58212fbd53dd3ea8ead8b0ca8f3dc> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/52301345487f278365be0546cb4b42c7> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/be4190e3a06df3cdccd38d7856a1d6a9> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/0f562c59c57b00337b485755051f30bb> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/07ab033401f78445394be4c8d4810b5e>
- gnomeExtensions.gsconnect <https://gist.github.com/1e3c9b78fa8e93ae17caf5d11a67c5c8>
- gnomeExtensions.night-theme-switcher <https://gist.github.com/171e321a2912929f1c10bb0aae44152f>
- herbstluftwm <https://gist.github.com/63635d9167db54c3d3185da09d4f13de>
- rep <https://gist.github.com/cff1f7a7a06191363aab5c447bcdd773> (kakounePlugins.rep)
- luksmeta <https://gist.github.com/d5df27ac52eaf230d4677f703a81af42>
- tang <https://gist.github.com/282dc8d95ace23153d4319b8a9c13b22>
- udiskie <https://gist.github.com/a2c0a4d69b5c4a0407121abc072b0bbc>

--------

Result of `nixpkgs-review pr 116808` at 6829f9e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  10 packages skipped due to time constraints:

- apostrophe
- asciidoc-full-with-plugins
- ccacheStdenv
- gnomeExtensions.easyScreenCast
- manim
- ne
- nuweb
- pantheon.elementary-session-settings
- texlive.combined.scheme-full
- texlive.combined.scheme-medium

  15 packages built successfully:

- adapta-gtk-theme <https://gist.github.com/f2b6e901ae7aeaf5e69e6981233766c7>
- asciidoc-full <https://gist.github.com/c3d834c89984a5237d4318171c2ec894>
- btrbk <https://gist.github.com/6f0cbf8e7866500e0d3b81ac8e77ed0c>
- ccache <https://gist.github.com/3f665d83dd8426424177c336f7e20dba>
- chrome-gnome-shell <https://gist.github.com/ab731e0d4dfbeb689c29d376a6b74d62>
- disorderfs <https://gist.github.com/4d8ed99fbd53926f70c6fd1c88236f23>
- gnome3.gnome-session <https://gist.github.com/a6b862864585a62e32141f0cdf0c7561> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/2ba502c0510549b474ca3b30305b1894> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/abe20ae4b6efff9f15e793423dbfd56b> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/65f86ca7e3d6b456991c72e0ade0a776> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/17b9c68c740a52d175ea2451b166476c>
- gnomeExtensions.gsconnect <https://gist.github.com/337779ad9020de3d91546c56f9f8f60b>
- herbstluftwm <https://gist.github.com/f8efbaf65bd250b193c36656fa5dc4f4>
- rep <https://gist.github.com/3ac4c4ff70520ebc45b96cdd991ef45f> (kakounePlugins.rep)
- udiskie <https://gist.github.com/b614fe22459840dd314ec48314d0c435>
