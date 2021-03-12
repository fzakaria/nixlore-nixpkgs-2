From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoc: patchPhase -> postPatch
Date: Fri, 12 Mar 2021 00:00:27 +0000
Message-ID: <116003.c797134981@nixpkgs.nixlore.dev>
In-Reply-To: <116003@nixpkgs.nixlore.dev>
References: <116003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116003#issuecomment-797134981
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116003` at fa6fe18e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  840 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amule
- amuleDaemon
- amuleGui
- apfelgrid
- ...

  17249 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- R
- SDL
- ...

  60 packages built successfully:

- asciidoc <https://gist.github.com/d27e6f007f7948efd9cd0ecc88f9eb6f>
- cryptsetup <https://gist.github.com/d2f9d19cfb47570ba9e8dfed0fc43ffa>
- desktop-file-utils <https://gist.github.com/04b8eac5352711b179c0d1c2f1609549>
- fontconfig <https://gist.github.com/f14c56209cf4fdbc5ec179f74a5846e1>
- fribidi <https://gist.github.com/db4f1664c05025bbfdf8408814a644c4>
- gd <https://gist.github.com/1bb4d92f66b48f618beeb416948d1ebe>
- glib <https://gist.github.com/a80663eaafe6dfd8dbe139df642274f1> (gnome2.glib ,gnome3.glib)
- gtk-doc <https://gist.github.com/3a4ed427d6faf65839608ebce86abbe0> (gnome2.gtkdoc)
- gts <https://gist.github.com/a469a34f273aea47fa6cfff014a9e597>
- hidapi <https://gist.github.com/0bfd0bacefa945de02564c93ec6610ab>
- libdrm <https://gist.github.com/975e9ff6c7c991bd460730e2aae6660d>
- libfido2 <https://gist.github.com/1f18dd7ee81c4b41b3ceabdb86003338>
- libglvnd <https://gist.github.com/1917ff546c588f43057dc572ac6d5158>
- libmicrodns <https://gist.github.com/2b0527c5cb1111b650ae4939ec016c1b>
- libsysprof-capture <https://gist.github.com/d9dabe7bf0ce4eca14c919651e4c7912>
- libusb1 <https://gist.github.com/1aaf083b125e692651ecdb3a3becf42f>
- libva-minimal <https://gist.github.com/a3c7975bc7117a1d9ff536c55ad9a4d1>
- libvdpau <https://gist.github.com/ac86904f67c1a288610983b445e4acfb>
- libxkbcommon <https://gist.github.com/f7c5fe04b4f705ce2f15c8ddb335128c> (libxkbcommon_8)
- lvm2 <https://gist.github.com/00a73d63e84028eaabea0e57211f8449>
- ninja <https://gist.github.com/7d9e5242375753778345fc4b53a2fe13>
- openssh <https://gist.github.com/82d68ea83679d492082942e60b03ad33>
- poppler_data <https://gist.github.com/b84b89ad681a6cdaedcb6a39db8fd2fc>
- python38Packages.fontforge <https://gist.github.com/6f6e582f4f23fab570adda51e5716fa9>
- shared-mime-info <https://gist.github.com/b4fe792bba28894766b77b6df84bf89c>
- systemdMinimal <https://gist.github.com/17487ec2a186895fb66aba0694a75db0>
- wayland <https://gist.github.com/5ea2dacc426dc6cc4a80959a7d7aa791>
- wayland-protocols <https://gist.github.com/bd2e673b4e876917d3f5d09324286253>
- xkeyboard_config <https://gist.github.com/386dcb94f08b307acdf7df07fe6b531b> (xorg.xkeyboardconfig)
- xlibsWrapper <https://gist.github.com/a37ec6be3b5f29652e35a1884b3ce9a9> (xorg.xlibsWrapper)
- xorg.libICE <https://gist.github.com/14126d7b361d2820a15792c3639a20ce>
- xorg.libSM <https://gist.github.com/78a7122d4f43f64b419eeaeffc3a8849>
- xorg.libX11 <https://gist.github.com/9c611d251187215cd78c501420cb53bf>
- xorg.libXScrnSaver <https://gist.github.com/b1bea629b83784d9cf690f9dfbd5b8c9>
- xorg.libXau <https://gist.github.com/9c603537bfbcd17e24fc29a658098a7d>
- xorg.libXcomposite <https://gist.github.com/f3e8fd965dbf3de324d820706be55c12>
- xorg.libXcursor <https://gist.github.com/4126169daa8cb691c7ca584f8e85e66e>
- xorg.libXdamage <https://gist.github.com/af6677e2f05c296b8b6f3fd6fd8873c7>
- xorg.libXdmcp <https://gist.github.com/6db80afe4bcc2e46425b1d83c53b1dd6>
- xorg.libXext <https://gist.github.com/30e9d733c9a2f391ef0b4b48c9d91295>
- xorg.libXfixes <https://gist.github.com/d669968c188cb16e7d6e269bfad016c1>
- xorg.libXft <https://gist.github.com/b622c78de3f398c689461b1ee8cd66f7>
- xorg.libXi <https://gist.github.com/539214b02a9753e5c7d40534accbc265>
- xorg.libXinerama <https://gist.github.com/5bba68a4c89ca8b38102f336e202f21f>
- xorg.libXrandr <https://gist.github.com/48433b64dff4b11cc4a09ff71ca87976>
- xorg.libXrender <https://gist.github.com/c434db0439ee7d074bb6015f5070e833>
- xorg.libXt <https://gist.github.com/57bd86f069455d75a3276d6fa08f4b41>
- xorg.libXtst <https://gist.github.com/6eeeddbc04759edb49e20f528939d560>
- xorg.libXv <https://gist.github.com/2054db51e59c651bebd6ba90a9f7dd78>
- xorg.libXvMC <https://gist.github.com/5f7400b1f34c9c51cbcdfd5addaf3794>
- xorg.libXxf86vm <https://gist.github.com/30fbe224339dfa8202dc41ac9bfa8686>
- xorg.libxcb <https://gist.github.com/a06f80f824debae7b20cbf2ecf697b5d>
- xorg.libxshmfence <https://gist.github.com/8799ec870a49b132d5d5a4068449c093>
- xorg.xcbutil <https://gist.github.com/453cc8e113578fb1b7b6afe061af70d9>
- xorg.xcbutilimage <https://gist.github.com/92f68da3e74c9f99d197445d440b5796>
- xorg.xcbutilkeysyms <https://gist.github.com/bb6f6c332c3e4ea71ea2f16fb8f12e30>
- xorg.xcbutilrenderutil <https://gist.github.com/5eb838005ffe61b639979120d03a4683>
- xorg.xcbutilwm <https://gist.github.com/d3f6df29fd753fa69feece8229b9c8f3>
- xorg.xorgproto <https://gist.github.com/60f066429d808de9a113160e94191411>
- zeromq <https://gist.github.com/562989ae68df4f68a180e9a9dc2d9e3a> (zeromq4)

--------

Result of `nixpkgs-review pr 116003` at fa6fe18e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  729 packages marked as broken and skipped:

- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- alliance
- amule
- amuleDaemon
- amuleGui
- aqemu
- atom-beta
- ...

  19380 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- Literate
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- ...

  61 packages built successfully:

- asciidoc <https://gist.github.com/4499a4deb2b714613e874a958b865fb2>
- cryptsetup <https://gist.github.com/d142e8ea3a0ddbbf185ce8e84e817ff7>
- dejavu_fonts
- desktop-file-utils <https://gist.github.com/a256c755211d31e4e257f76bfe65a738>
- fontconfig <https://gist.github.com/abc1409e2a78f03ac42f9b11eabab3c1>
- fribidi <https://gist.github.com/bb04839dfb771719bbe128d552a3a6bc>
- gd <https://gist.github.com/63bbb3413eee73a290c68cb0c9518301>
- glib <https://gist.github.com/c7b27606fcc4791fa5e674a0533885cc> (gnome2.glib ,gnome3.glib)
- gtk-doc <https://gist.github.com/5a04c4ce6ca4155d1694a1f1a23165ca> (gnome2.gtkdoc)
- gts <https://gist.github.com/720f72d944441d230c1e50045e9ca0de>
- hidapi <https://gist.github.com/c68452e76fdfd69d12f4bd84fa21837e>
- libdrm <https://gist.github.com/49805f7ebbabceac066f46efe23eb556>
- libfido2 <https://gist.github.com/f5e92adafa627c7f095c561c40afb005>
- libglvnd <https://gist.github.com/cbafe103d24098c44509a0135664435f>
- libmicrodns <https://gist.github.com/f13fc732807bbb4a6e2e3e0f6177d060>
- libsysprof-capture <https://gist.github.com/375c83dc82b8c0fd9a57d7809222fd5d>
- libusb1 <https://gist.github.com/9393c6e1867ba81ee6fafc39612791f9>
- libva-minimal <https://gist.github.com/f9d8c39eaa27a1eef19bee8693cf45b7>
- libvdpau <https://gist.github.com/ada30d64c06fb0fd88a7b506834b566b>
- libxkbcommon <https://gist.github.com/a78c45811ea47ca2600c78868ebc5854> (libxkbcommon_8)
- lvm2 <https://gist.github.com/0b933a0030264e478d4a29a0197119d6>
- ninja <https://gist.github.com/6bc17365e8cdef355c043d4ce29e7030>
- openssh <https://gist.github.com/a40e8ca2a4da4bc8ef8a3c29818e59fd>
- poppler_data <https://gist.github.com/91df754746bda1e5e30f7428e02d2185>
- python38Packages.fontforge <https://gist.github.com/ece3a5492dfb373f2f37510da5064fc7>
- shared-mime-info <https://gist.github.com/d5cb1566bc7d4275b55ee71a0cf21bf8>
- systemdMinimal <https://gist.github.com/626eb73d09510e29a0c92b13264639e3>
- wayland <https://gist.github.com/532ebc9c864df26a1f39653a8fff998d>
- wayland-protocols <https://gist.github.com/78e20e639506c185f1e1cc3ddf9f4b6f>
- xkeyboard_config <https://gist.github.com/ff1acefc1838afa2a4c50d391dfb7530> (xorg.xkeyboardconfig)
- xlibsWrapper <https://gist.github.com/5ff1ea6b53e357502461794a9d55b968> (xorg.xlibsWrapper)
- xorg.libICE <https://gist.github.com/2c22c3bf020e7c6217640215c6518a2b>
- xorg.libSM <https://gist.github.com/ebca3bd824d43a2c273d0e0ab522ccd7>
- xorg.libX11 <https://gist.github.com/11142d34df6413b56819ca82a84701c8>
- xorg.libXScrnSaver <https://gist.github.com/387748447b1baa9785459f8abf80c617>
- xorg.libXau <https://gist.github.com/2e5421a72a865b7bc32195f02a34bf0d>
- xorg.libXcomposite <https://gist.github.com/e2cb5448b22735c7753e47100be3fefa>
- xorg.libXcursor <https://gist.github.com/e824e95e1569acf795993aa54e4f701c>
- xorg.libXdamage <https://gist.github.com/a8b2ac52198326701056ded2374a733b>
- xorg.libXdmcp <https://gist.github.com/ea72ac1d900a18b67c1a3c7714f268c8>
- xorg.libXext <https://gist.github.com/3b8d72a227bc8ed642c9fbd66a8f4cee>
- xorg.libXfixes <https://gist.github.com/7e4a78a68d0b9c9f23ddda978260047d>
- xorg.libXft <https://gist.github.com/1623e8745eb4c9abe2e23cab7d4f2052>
- xorg.libXi <https://gist.github.com/a228efda3cf86383226a42c3cc28bb56>
- xorg.libXinerama <https://gist.github.com/134fe78eb122f661eb2d4a71117eef13>
- xorg.libXrandr <https://gist.github.com/635d43048e809f15d780a42a63539453>
- xorg.libXrender <https://gist.github.com/c8a5c05c4cba599376c7f7ec45ce702a>
- xorg.libXt <https://gist.github.com/8f4d723bbeb4bbfdc2e184b32751977a>
- xorg.libXtst <https://gist.github.com/404d987fff7a2ba3179d78ed8be07c53>
- xorg.libXv <https://gist.github.com/02a046f665d2543369603934d606f6f0>
- xorg.libXvMC <https://gist.github.com/f4a449c2cdb07439a11dc7ed7111066b>
- xorg.libXxf86vm <https://gist.github.com/9830c66b7dc75556cef019f898a7cac0>
- xorg.libxcb <https://gist.github.com/c3126836dd0964271a5758286a2921b5>
- xorg.libxshmfence <https://gist.github.com/a38a751af63ca206ae7ffd1b0ce37cf8>
- xorg.xcbutil <https://gist.github.com/436331f28cd126e336fc1d97e1bc376c>
- xorg.xcbutilimage <https://gist.github.com/6d8b2ee1eb809e3e6b7e32327417d8bd>
- xorg.xcbutilkeysyms <https://gist.github.com/5ed6b6db582c51f756690f988d0ad369>
- xorg.xcbutilrenderutil <https://gist.github.com/9f26860c328a56bf8f499cd49687e9d4>
- xorg.xcbutilwm <https://gist.github.com/99518b4401c1467a292a06adf35581d9>
- xorg.xorgproto <https://gist.github.com/7a3354376a10ff0c2890b76f33a542de>
- zeromq <https://gist.github.com/7746b7f14ad0c17dfac2047409b04337> (zeromq4)
