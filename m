From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Fri, 06 Nov 2020 22:04:54 +0000
Message-ID: <102594.c723320714@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-723320714
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar @gnidorah 
That long rebuild has finally failed (with a timeout error :cry:):
```
Generating example images
Fontconfig error: Cannot load default config file

** (gegl-tester:8658): WARNING **: 21:41:25.281: cast-format: input-format or output-format are not set
gegl:border-align  hash = 109c3f3685488a9952ca07ef18387850
gegl:scale-ratio:  FAIL 16e66cb9ac246d5a5059acfd5bda78aa != bbd9ada0a890f265b66eda5f5a48dc67
gegl:scale-size  OK
gegl:scale-size-keepaspect:  FAIL b33d2a27cb6bc90936675aff48152bb8 != 21055a7509bb983967ab03a37200931a
gegl:rotate:  FAIL a4b75948c622db55845833ab12862f06 != 4ac5d42bb82187a705a2ecd640353490
gegl:reflect:  hash = 4e061e4f307b224a76b15d1c9b96a300
gegl:shear:  FAIL 8d3e4f22177c762eaa1c0e36fd94d3b8 != 3d26408e0d03bb534fe1492453409519
gegl:translate:  FAIL 4e061e4f307b224a76b15d1c9b96a300 != 8d3700ec06e9cbba3cb2b4a9f3061a10
gegl:transform  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:reset-origin  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:rotate-on-center:  FAIL 56364877847910b8cdc2d3be9384c04d != 1b5001df3a4e6f964009308c116e7e1f
gegl:lcms-from-profile  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:npd  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:vector-stroke:  FAIL 7220be79a5455bed219cb16661275dd0 != 0607e4aa12dbfc95a9a0b938b4e035a2
gegl:fill-path:  OK
gegl:path:  FAIL 80c51cf96d0dcdf6610c8d3084995a76 != eba13d16fba3284ceee264073ebfa356
gegl:cache  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:cast-format  hash = f1b3ab0f1e84ec5882f23aee0a0c68f6
gegl:absolute  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:alien-map  OK
gegl:brightness-contrast:  OK
gegl:color-overlay  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:color-rotate  hash = bbcc90e41d83f18bea505ac2271878e1
gegl:color-temperature:  OK
gegl:component-extract  OK
gegl:contrast-curve  OK
gegl:exposure:  FAIL 4e061e4f307b224a76b15d1c9b96a300 != 967bd5777363d1fec59f04889f358a99
gegl:gray  FAIL 43ddd80572ab34095298ac7c36368b0c != c5623beeef052a9b47acd178dd420864
gegl:hue-chroma  OK
gegl:invert-gamma  OK
gegl:invert-linear  OK
gegl:levels:  OK
gegl:mono-mixer  FAIL a3137fe85bdfbef1dee30415fe7019df != c0c510a2f89c949190fe1d456ae543dc
gegl:newsprint:  FAIL 4e061e4f307b224a76b15d1c9b96a300 != f680e099d412e28dfa26f9b19e34109f
gegl:noise-cie-lch  FAIL e383b22fe2821d2255eb5ba44f7f4608 != 7b01f2a1f2d866e1349748b70403b2a4
gegl:noise-hsv  FAIL e750e20f35e03f6c64a38bcc9c11490d != 742a94075b6ddfaf86638691bf654b3b
gegl:noise-hurl  OK
gegl:noise-rgb  FAIL b92f11f3a5f288c4f0e20afb0bba054f != 3f537624e94b49109b5d809363b25ef0
gegl:posterize  OK
gegl:rgb-clip  FAIL ffb9e86edb25bc92e8d4e68f59bbb04b != d44569682486dd5187db20243520ff5d
gegl:saturation  FAIL ffb9e86edb25bc92e8d4e68f59bbb04b != 584bfe714947a573f10399965c8b45b0
gegl:sepia  OK
gegl:svg-huerotate  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:svg-luminancetoalpha  OK
gegl:svg-matrix  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:svg-saturate  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:unpremultiply  OK
gegl:value-invert  FAIL 98a6a7c2b289209dc7ce9309063a6796 != 1457b5c30de7a730a54c80028097e046
gegl:vignette  FAIL 5729f1fc351080ac5d221fbe751f2b8b != 519798f9fd053ae9ef52fb179182c615
gegl:channel-mixer  FAIL ffb9e86edb25bc92e8d4e68f59bbb04b != c7b822f909ec17da9c6fa4259d076da6
gegl:color-exchange  FAIL ffb9e86edb25bc92e8d4e68f59bbb04b != d44569682486dd5187db20243520ff5d
gegl:color-to-alpha:  OK
gegl:lens-flare  FAIL 202b3fdd87aed2dc3a10da9c9cad5608 != ad7ee885223deeb38ed660627f6e8dc6
gegl:red-eye-removal  FAIL 8b0b4751b4a1ffac1ba4ff6d08e48a1a != 30bed05acd7bde632fad8d40cf686075
gegl:supernova  OK
gegl:texturize-canvas  OK
gegl:video-degradation  OK
gegl:bilateral-filter  FAIL 5cfcdea9b2f5917f48c54a8972374d8a != ae2daa632761f829c4a59225f17bf211
gegl:c2g:  hash = fe4ed948c34b3e73c7f6823513110bd3
gegl:convolution-matrix  FAIL 4eddc0aaa970a59ee8a813627874cdf3 != 22d2d47a2da3d3e7cd402ea9fa1a3a25
gegl:edge-sobel  FAIL 22e4d815d731db171cef6257c7a95317 != d75a32d401a11b715bd28277a5962882
gegl:image-gradient  FAIL 3bc1f4413a06969bf86606d621969651 != 6cd95bf706d744b31b475b3500941f3c
gegl:mean-curvature-blur  FAIL 8856d371c39a439e501dc2f2a74d6417 != 87ef39a3c8f9b9020b54c260a39d0e1f
gegl:median-blur  OK
gegl:motion-blur-linear  FAIL e3ec2585f3acbdae5707a52b0a50c53b != 2bac2e03cd14f2aac805bbfac9581b59
gegl:noise-pick  FAIL 0634d248731c51f4784749b934c05bd2 != 9ce949376eb179e98e0c677911fa76e8
gegl:noise-reduction  FAIL 38c82bb87c71ebff3cae1ced28ac3b73 != 7cd18da7f407f4bc6f917c8318e50b59
gegl:noise-spread  FAIL c53483232973300e961be9819026f997 != 89c0d73afd19917ba1e7bad435ff63b4
gegl:normal-map  FAIL 59c0af6158719538c0a77bc459b20779 != 5f6052195f03b52185942a2c1fecd98d
gegl:pixelize  OK
gegl:snn-mean  FAIL 1f5c30085011311cf743ddc91a44f1f0 != dc342e01d1016f92f21d1b2196dc1a7f
gegl:stress:  hash = 4fcaee178f4aa04f4aa7716ab4d22ee3
gegl:wavelet-blur-1d  FAIL f7879e0dcf29fa78df7b2c400842ddce != 71ac3a58677d8efd8099fc761bdc5572
gegl:antialias:  FAIL 4e061e4f307b224a76b15d1c9b96a300 != 457b979c0b7f6ff9b41549e05388e67f
gegl:cubism  FAIL fe131f5ed2842b0b09739e16d7e5960d != 142b7257d4783a35afbbaaf185a1cf61
gegl:deinterlace  FAIL c1b3b9cdb55e737e6282a90603df9755 != 2cd603036c2cc3f0221e0fc5684dd919
gegl:edge-laplace  FAIL c4ecceb172485fb4550e4b31a43eb2b1 != d3a424e41c50688927d0b2519a4e92db
gegl:edge  FAIL 839d8cc002b4f8da0d7387616e08f799 != 9d6ae823f6e380f30f9acbda88bbfb6d
gegl:emboss  FAIL 6819c87af82ccc2f295cddf04781ec69 != af0c6c39428853e1010fa4c51ee67c7d
gegl:engrave  OK
gegl:mosaic  FAIL 436ca4a9f1046bae86054fa2ee8e4a57 != 8d4594ee22e3f792429f0089728c1310
gegl:motion-blur-circular  FAIL 540193ad28e012554ef906c12193d450 != c6735b5cf3c94b24a11f0ed3d4dac954
gegl:motion-blur-zoom  FAIL c76c31c4de489aac562a1fc2fdaedc4f != 3d1d0f7f64ca1ff5b84408cd8db9aefa
gegl:noise-slur  OK
gegl:ripple  FAIL 0e7f10c99853aaae6e7752d4c99d8359 != 7f291e2dfcc59d6832be21c839e58963
gegl:shift  FAIL 39f4bbcb328f83641e8ada109c86c4c9 != da717d8c0cad7ed5a500d1f322821d89
gegl:softglow  OK
gegl:tile-glass  FAIL 1cbbd91251831ec9f280536fa7a81cc2 != 3a564b45ae023a0f7acf1146c81fe41d
gegl:value-propagate  FAIL 831de8793d5501d8fb9c2462466f1721 != e83d141dad2bc9274b562273867eda71
gegl:waves  FAIL f837b522cfcdd983f2c49f3aac214757 != 5c9428be7c567630854d681617bc245f
gegl:color-enhance  FAIL 41ef79339fd722b64aa3520c33ff6f52 != a0d2c5b2bdf39c93bb2c2bdf2a9ea857
gegl:copy-buffer  OK
gegl:dither:  OK
gegl:domain-transform  hash = 9d839fd6175eef11ade3a15fda8eebc9
gegl:edge-neon  OK
gegl:fattal02  FAIL 4dc0f99d5eda4d2e15d0f3793ca6a188 != 6c025821070a93a3feae9fe2e563b9d0
gegl:gblur-1d  OK
gegl:stereographic-projection:  hash = 36f3d3efea251ded0d16c447c565922c
gegl:long-shadow  FAIL 7e3c16678d971e1ecb3c204770659bfd != 0fdf6db2382f0c1a2919ef5684c7dc30
gegl:mantiuk06  FAIL 0c946d46ee35440b1c4cfd1b9bc2dad7 != f4a012c4fc0ced9c85a6424799b15fd6
gegl:mblur  hash = e5c89dc5f44e6bbf5af4eeed3ea3c3d9
gegl:mirrors  FAIL 29aea116dd3ecf595ae19df9dcfc65a5 != 3e0a6b68f7211b45731d9d746ee9e279
gegl:panorama-projection:  FAIL cf1ca4a0ffba4ca6157768a34653935d != 3ab9831053ff0a9e32623ecc8a148e67
gegl:reinhard05  FAIL 51e2fca2f7529a0332795ebaafa150a0 != ce38b47d455298d78db3a91748c4f9a5
gegl:slic  OK
gegl:spherize  hash = 6c5e9978596f9390c48ba073860fbd33
gegl:tile-seamless  FAIL 14f3c3ee1410ece7272ee0ff9ffe7043 != 7d710478556cd8d7ee6b1d1dd2a822ed
gegl:tile:  OK
gegl:waterpixels  OK
gegl:watershed-transform  FAIL 983ef24a840ad8e46698ffd7cd11f5b8 != c5623beeef052a9b47acd178dd420864
gegl:distance-transform:  FAIL 620bf37294bca66e4190da60c5be5622 != 31dd3c9b78a79583db929b0f77a56191
gegl:apply-lens:  FAIL 5671c40d52db36c66569ca2e41296c00 != 4230b1cd886d335503ff436f97b82465
gegl:cartoon  FAIL 4591b26793c4fe3b865b671df289e1ee != ef2005279a968cc34f597e5ed0b5fc05
gegl:displace  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:fractal-trace  FAIL 10e7ba9522d25ffcd242c7e77d6b5280 != 7636e00bd6be1d6079abf71ab0db00c7
gegl:illusion  FAIL a0fd195e336df0608a4ec7413f6e12a4 != 577ee48aed3b49af531e8a9a10676af9
gegl:lens-distortion:  FAIL e2a6800b59b9b29bc1ebe994c3f79928 != ce6cba76344b72c420110072e65b6c7a
gegl:maze  OK
gegl:photocopy  FAIL 711b12475b7bdab15f9f29bdbf4379b5 != d2f210ce9e61b81ebd58a5eb7dfe9dd7
gegl:polar-coordinates  OK
gegl:tile-paper  OK
gegl:whirl-pinch  FAIL cd55e78cba530fc94254cf59425e941e != e24f6a5ec8c1c7faead1dbeeae34e386
gegl:wind  OK
gegl:bloom  hash = ab23acffc881bde3fa22458bba89e9ed
gegl:color-assimilation-grid  hash = 0a082eeef549e25bcd921f1e09e28b31
gegl:difference-of-gaussians  OK
gegl:gaussian-blur  FAIL 116d752d36d93bc06f71b0f11c8c73b0 != c33a8c5df033c403fceb47735cde22e3
gegl:gegl  FAIL ffb9e86edb25bc92e8d4e68f59bbb04b != 29bf5654242f069e2867ba9cb41d8d4e
gegl:high-pass  FAIL cf04bb714a173f1f71da8af283b8a894 != 62261a5feb6c696f76cb80e68f4930e2
gegl:pack  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:rectangle  OK
gegl:recursive-transform  hash = 4fb51936e6cb594c1d79462280f21440
gegl:unsharp-mask  FAIL 928da4281a4167d6349e7277ce72ff62 != 5f94a8d1b946c82b1f066f50b9648a5a
gegl:wavelet-blur  OK
gegl:focus-blur  hash = a6f7a6425769c7d8b1d277a5c3f25973
gegl:variable-blur  hash = 553023d2b937e2ebeb216a7999dd12b3
gegl:shadows-highlights  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:add  OK
svg:clear  OK
svg:color-burn  FAIL 1236d7a59418bad7467db950479319b5 != e9f58c8e3b67d0ed84d1e1875c414159
svg:color-dodge  OK
svg:darken  OK
svg:difference  OK
gegl:divide  OK
svg:dst-atop  OK
svg:dst-in  OK
svg:dst-out  OK
svg:dst-over  OK
svg:dst  OK
svg:exclusion  OK
gegl:gamma  OK
svg:hard-light  OK
svg:lighten  OK
gegl:multiply  OK
svg:overlay  OK
svg:plus  OK
svg:screen  OK
gegl:soft-light  OK
svg:src-atop  OK
svg:src-in  OK
svg:src-out  OK
svg:src  OK
gegl:subtract  OK
svg:xor  OK
gegl:mix  OK
gegl:opacity  OK
svg:src-over  OK
gegl:threshold:  FAIL 5eab2520fa6e1ab9f321976d7eb3e238 != d20432270a1364932ee88a326a3e26c8
gegl:weighted-blend  OK
gegl:shadows-highlights-correction  hash = 26edcb1732f29cbbd3ca543c76e57c9b
gegl:matting-levin  hash = ad8719c0c19781a709110dbfe5209b3e
gegl:crop:  OK
gegl:map-absolute  hash = f1b3ab0f1e84ec5882f23aee0a0c68f6
gegl:map-relative:  FAIL 17cab1e3aa06a6d7a597c0ab98dfd820 != c662bb6323771333ee49f7a30638eb22
gegl:lens-blur  hash = c5dc4c97b0dacbe3fee41cefca1e6f42
gegl:bump-map  hash = ffb9e86edb25bc92e8d4e68f59bbb04b
gegl:gaussian-blur-selective  OK
gegl:text:  hash = 3ff6aabf33af707520ebb3cc79207efb
gegl:checkerboard  OK
gegl:color  OK
gegl:grid  OK
gegl:linear-gradient  FAIL 7c514dcf1a0d580fe52476084246a0f4 != f53de20993b50915061e67e69ab006f4
gegl:cell-noise  OK
gegl:perlin-noise  OK
gegl:simplex-noise  OK
gegl:radial-gradient  FAIL 3b1c6367858882e778f4dbde0ba0e3d2 != ff1e65a10aea0e973ef6191912137d92
gegl:bayer-matrix  OK
gegl:diffraction-patterns  OK
gegl:fractal-explorer  OK
gegl:linear-sinusoid  OK
gegl:noise-solid  OK
gegl:sinus  OK
gegl:spiral  OK
gegl:plasma  FAIL b11bc3ad1089f155a5d0642b4aca8791 != f5b2ec90eaf0b44d9b06130b3abb73c9
gegl:oilify  FAIL 8cdf7cedd9f56deb8d09c491ec750527 != eb7a8c8106cb6ff616965c0183dc130b
gegl:piecewise-blend  hash = f1b3ab0f1e84ec5882f23aee0a0c68f6


without opencl acceleration
Maybe see bug https://bugzilla.gnome.org/show_bug.cgi?id=780226
77 operations producing unexpected hashes:
gegl:scale-ratio 16e66cb9ac246d5a5059acfd5bda78aa != bbd9ada0a890f265b66eda5f5a48dc67
gegl:scale-size-keepaspect b33d2a27cb6bc90936675aff48152bb8 != 21055a7509bb983967ab03a37200931a
gegl:rotate a4b75948c622db55845833ab12862f06 != 4ac5d42bb82187a705a2ecd640353490
gegl:shear 8d3e4f22177c762eaa1c0e36fd94d3b8 != 3d26408e0d03bb534fe1492453409519
gegl:translate 4e061e4f307b224a76b15d1c9b96a300 != 8d3700ec06e9cbba3cb2b4a9f3061a10
gegl:rotate-on-center 56364877847910b8cdc2d3be9384c04d != 1b5001df3a4e6f964009308c116e7e1f
gegl:vector-stroke 7220be79a5455bed219cb16661275dd0 != 0607e4aa12dbfc95a9a0b938b4e035a2
gegl:path 80c51cf96d0dcdf6610c8d3084995a76 != eba13d16fba3284ceee264073ebfa356
gegl:exposure 4e061e4f307b224a76b15d1c9b96a300 != 967bd5777363d1fec59f04889f358a99
gegl:gray 43ddd80572ab34095298ac7c36368b0c != c5623beeef052a9b47acd178dd420864
gegl:mono-mixer a3137fe85bdfbef1dee30415fe7019df != c0c510a2f89c949190fe1d456ae543dc
gegl:newsprint 4e061e4f307b224a76b15d1c9b96a300 != f680e099d412e28dfa26f9b19e34109f
gegl:noise-cie-lch e383b22fe2821d2255eb5ba44f7f4608 != 7b01f2a1f2d866e1349748b70403b2a4
gegl:noise-hsv e750e20f35e03f6c64a38bcc9c11490d != 742a94075b6ddfaf86638691bf654b3b
gegl:noise-rgb b92f11f3a5f288c4f0e20afb0bba054f != 3f537624e94b49109b5d809363b25ef0
gegl:rgb-clip ffb9e86edb25bc92e8d4e68f59bbb04b != d44569682486dd5187db20243520ff5d
gegl:saturation ffb9e86edb25bc92e8d4e68f59bbb04b != 584bfe714947a573f10399965c8b45b0
gegl:value-invert 98a6a7c2b289209dc7ce9309063a6796 != 1457b5c30de7a730a54c80028097e046
gegl:vignette 5729f1fc351080ac5d221fbe751f2b8b != 519798f9fd053ae9ef52fb179182c615
gegl:channel-mixer ffb9e86edb25bc92e8d4e68f59bbb04b != c7b822f909ec17da9c6fa4259d076da6
gegl:color-exchange ffb9e86edb25bc92e8d4e68f59bbb04b != d44569682486dd5187db20243520ff5d
gegl:lens-flare 202b3fdd87aed2dc3a10da9c9cad5608 != ad7ee885223deeb38ed660627f6e8dc6
gegl:red-eye-removal 8b0b4751b4a1ffac1ba4ff6d08e48a1a != 30bed05acd7bde632fad8d40cf686075
gegl:bilateral-filter 5cfcdea9b2f5917f48c54a8972374d8a != ae2daa632761f829c4a59225f17bf211
gegl:convolution-matrix 4eddc0aaa970a59ee8a813627874cdf3 != 22d2d47a2da3d3e7cd402ea9fa1a3a25
gegl:edge-sobel 22e4d815d731db171cef6257c7a95317 != d75a32d401a11b715bd28277a5962882
gegl:image-gradient 3bc1f4413a06969bf86606d621969651 != 6cd95bf706d744b31b475b3500941f3c
gegl:mean-curvature-blur 8856d371c39a439e501dc2f2a74d6417 != 87ef39a3c8f9b9020b54c260a39d0e1f
gegl:motion-blur-linear e3ec2585f3acbdae5707a52b0a50c53b != 2bac2e03cd14f2aac805bbfac9581b59
gegl:noise-pick 0634d248731c51f4784749b934c05bd2 != 9ce949376eb179e98e0c677911fa76e8
gegl:noise-reduction 38c82bb87c71ebff3cae1ced28ac3b73 != 7cd18da7f407f4bc6f917c8318e50b59
gegl:noise-spread c53483232973300e961be9819026f997 != 89c0d73afd19917ba1e7bad435ff63b4
gegl:normal-map 59c0af6158719538c0a77bc459b20779 != 5f6052195f03b52185942a2c1fecd98d
gegl:snn-mean 1f5c30085011311cf743ddc91a44f1f0 != dc342e01d1016f92f21d1b2196dc1a7f
gegl:wavelet-blur-1d f7879e0dcf29fa78df7b2c400842ddce != 71ac3a58677d8efd8099fc761bdc5572
gegl:antialias 4e061e4f307b224a76b15d1c9b96a300 != 457b979c0b7f6ff9b41549e05388e67f
gegl:cubism fe131f5ed2842b0b09739e16d7e5960d != 142b7257d4783a35afbbaaf185a1cf61
gegl:deinterlace c1b3b9cdb55e737e6282a90603df9755 != 2cd603036c2cc3f0221e0fc5684dd919
gegl:edge-laplace c4ecceb172485fb4550e4b31a43eb2b1 != d3a424e41c50688927d0b2519a4e92db
gegl:edge 839d8cc002b4f8da0d7387616e08f799 != 9d6ae823f6e380f30f9acbda88bbfb6d
gegl:emboss 6819c87af82ccc2f295cddf04781ec69 != af0c6c39428853e1010fa4c51ee67c7d
gegl:mosaic 436ca4a9f1046bae86054fa2ee8e4a57 != 8d4594ee22e3f792429f0089728c1310
gegl:motion-blur-circular 540193ad28e012554ef906c12193d450 != c6735b5cf3c94b24a11f0ed3d4dac954
gegl:motion-blur-zoom c76c31c4de489aac562a1fc2fdaedc4f != 3d1d0f7f64ca1ff5b84408cd8db9aefa
gegl:ripple 0e7f10c99853aaae6e7752d4c99d8359 != 7f291e2dfcc59d6832be21c839e58963
gegl:shift 39f4bbcb328f83641e8ada109c86c4c9 != da717d8c0cad7ed5a500d1f322821d89
gegl:tile-glass 1cbbd91251831ec9f280536fa7a81cc2 != 3a564b45ae023a0f7acf1146c81fe41d
gegl:value-propagate 831de8793d5501d8fb9c2462466f1721 != e83d141dad2bc9274b562273867eda71
gegl:waves f837b522cfcdd983f2c49f3aac214757 != 5c9428be7c567630854d681617bc245f
gegl:color-enhance 41ef79339fd722b64aa3520c33ff6f52 != a0d2c5b2bdf39c93bb2c2bdf2a9ea857
gegl:fattal02 4dc0f99d5eda4d2e15d0f3793ca6a188 != 6c025821070a93a3feae9fe2e563b9d0
gegl:long-shadow 7e3c16678d971e1ecb3c204770659bfd != 0fdf6db2382f0c1a2919ef5684c7dc30
gegl:mantiuk06 0c946d46ee35440b1c4cfd1b9bc2dad7 != f4a012c4fc0ced9c85a6424799b15fd6
gegl:mirrors 29aea116dd3ecf595ae19df9dcfc65a5 != 3e0a6b68f7211b45731d9d746ee9e279
gegl:panorama-projection cf1ca4a0ffba4ca6157768a34653935d != 3ab9831053ff0a9e32623ecc8a148e67
gegl:reinhard05 51e2fca2f7529a0332795ebaafa150a0 != ce38b47d455298d78db3a91748c4f9a5
gegl:tile-seamless 14f3c3ee1410ece7272ee0ff9ffe7043 != 7d710478556cd8d7ee6b1d1dd2a822ed
gegl:watershed-transform 983ef24a840ad8e46698ffd7cd11f5b8 != c5623beeef052a9b47acd178dd420864
gegl:distance-transform 620bf37294bca66e4190da60c5be5622 != 31dd3c9b78a79583db929b0f77a56191
gegl:apply-lens 5671c40d52db36c66569ca2e41296c00 != 4230b1cd886d335503ff436f97b82465
gegl:cartoon 4591b26793c4fe3b865b671df289e1ee != ef2005279a968cc34f597e5ed0b5fc05
gegl:fractal-trace 10e7ba9522d25ffcd242c7e77d6b5280 != 7636e00bd6be1d6079abf71ab0db00c7
gegl:illusion a0fd195e336df0608a4ec7413f6e12a4 != 577ee48aed3b49af531e8a9a10676af9
gegl:lens-distortion e2a6800b59b9b29bc1ebe994c3f79928 != ce6cba76344b72c420110072e65b6c7a
gegl:photocopy 711b12475b7bdab15f9f29bdbf4379b5 != d2f210ce9e61b81ebd58a5eb7dfe9dd7
gegl:whirl-pinch cd55e78cba530fc94254cf59425e941e != e24f6a5ec8c1c7faead1dbeeae34e386
gegl:gaussian-blur 116d752d36d93bc06f71b0f11c8c73b0 != c33a8c5df033c403fceb47735cde22e3
gegl:gegl ffb9e86edb25bc92e8d4e68f59bbb04b != 29bf5654242f069e2867ba9cb41d8d4e
gegl:high-pass cf04bb714a173f1f71da8af283b8a894 != 62261a5feb6c696f76cb80e68f4930e2
gegl:unsharp-mask 928da4281a4167d6349e7277ce72ff62 != 5f94a8d1b946c82b1f066f50b9648a5a
svg:color-burn 1236d7a59418bad7467db950479319b5 != e9f58c8e3b67d0ed84d1e1875c414159
gegl:threshold 5eab2520fa6e1ab9f321976d7eb3e238 != d20432270a1364932ee88a326a3e26c8
gegl:map-relative 17cab1e3aa06a6d7a597c0ab98dfd820 != c662bb6323771333ee49f7a30638eb22
gegl:linear-gradient 7c514dcf1a0d580fe52476084246a0f4 != f53de20993b50915061e67e69ab006f4
gegl:radial-gradient 3b1c6367858882e778f4dbde0ba0e3d2 != ff1e65a10aea0e973ef6191912137d92
gegl:plasma b11bc3ad1089f155a5d0642b4aca8791 != f5b2ec90eaf0b44d9b06130b3abb73c9
gegl:oilify 8cdf7cedd9f56deb8d09c491ec750527 != eb7a8c8106cb6ff616965c0183dc130b

running tests
check flags: -j8 -l8 test
[1 of 4] Compiling Prettyprinter.Render.Terminal.Internal ( src/Prettyprinter/Render/Terminal/Internal.hs, dist/build/Prettyprinter/Render/Terminal/Internal.p_o )
[0/1] Running all tests.
[5/8] Cythonizing /build/Cython-0.29.21/Cython/Plex/Actions.py
[6/8] Cythonizing /build/Cython-0.29.21/Cython/Plex/Scanners.py
  CC       util/libvirt_util_la-virnetdevvportprofile.lo
/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.    -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include   -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict    -g -O2 -DHAVE_AVX512F -mno-avx512f -c -o lib/jhash.lo lib/jhash.c
  CC [M]  drivers/gpu/drm/qxl/qxl_image.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict -g -O2 -DHAVE_AVX512F -mno-avx512f -c lib/jhash.c -o lib/jhash.o
  1/103 gegl:simple / backend-file                      OK             0.29s
[7/8] Cythonizing /build/Cython-0.29.21/Cython/Runtime/refnanny.pyx
/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.    -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include   -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict    -g -O2 -DHAVE_AVX512F -mno-avx512f -c -o lib/json.lo lib/json.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict -g -O2 -DHAVE_AVX512F -mno-avx512f -c lib/json.c -o lib/json.o
  2/103 gegl:simple / buffer-cast                       OK             0.23s
  CC [M]  drivers/gpu/drm/qxl/qxl_draw.o
  3/103 gegl:simple / buffer-changes                    OK             0.22s
  4/103 gegl:simple / buffer-extract                    OK             0.30s
  5/103 gegl:simple / buffer-hot-tile                   OK             0.28s
  CC [M]  drivers/gpu/drm/qxl/qxl_debugfs.o
[8/8] Cythonizing /build/Cython-0.29.21/Cython/Tempita/_tempita.py
/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.    -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include   -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict    -g -O2 -DHAVE_AVX512F -mno-avx512f -c -o lib/jsonrpc.lo lib/jsonrpc.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict -g -O2 -DHAVE_AVX512F -mno-avx512f -c lib/jsonrpc.c -o lib/jsonrpc.o
  CC [M]  drivers/gpu/drm/qxl/qxl_irq.o
/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.    -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include   -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict    -g -O2 -DHAVE_AVX512F -mno-avx512f -c -o lib/lacp.lo lib/lacp.c
  CC       util/libvirt_util_la-virnetlink.lo
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I ./include -I ./include -I ./lib -I ./lib -I/nix/store/jx0ibjlcgljnkwzfj6ij4f763fsns8h0-openssl-1.1.1h-dev/include -Wstrict-prototypes -Wall -Wextra -Wno-sign-compare -Wpointer-arith -Wformat -Wformat-security -Wswitch-enum -Wunused-parameter -Wbad-function-cast -Wcast-align -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-field-initializers -fno-strict-aliasing -Wswitch-bool -Wlogical-not-parentheses -Wsizeof-array-argument -Wbool-compare -Wshift-negative-value -Wduplicated-cond -Wshadow -Wmultistatement-macros -Wcast-align=strict -g -O2 -DHAVE_AVX512F -mno-avx512f -c lib/lacp.c -o lib/lacp.o
  CC [M]  drivers/gpu/drm/qxl/qxl_dumb.o
  6/103 gegl:simple / buffer-sharing                    OK             2.13s
2/2 xb-self-test         TIMEOUT        30.02s

Ok:                 1   
Expected Fail:      0   
Fail:               0   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            1   


The output from the failed tests:

2/2 xb-self-test         TIMEOUT        30.02s

--- command ---
21:41:42 G_TEST_BUILDDIR='/build/source/build/src' G_TEST_SRCDIR='/build/source/data' /build/source/build/src/xb-self-test
--- Listing only the last 100 lines from a long log. ---
strtab:       @32
strtab_ntags: 0
STRTAB @32

ok 13 /libxmlb/builder{empty}
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
(/build/source/build/src/xb-self-test:1270): GLib-GIO-DEBUG: 21:41:42.595: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
# XbSilo-DEBUG: attempting to load /build/temp.xmlb
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: attempting to load /build/temp.xmlb
# XbSilo-DEBUG: failed to load silo: Failed to open file ?/build/temp.xmlb?: open() failed: No such file or directory
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: failed to load silo: Failed to open file ?/build/temp.xmlb?: open() failed: No such file or directory
# XbSilo-DEBUG: compiling 17ec3c8c314ec8113064a5fda807e44134c01945?
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: compiling 17ec3c8c314ec8113064a5fda807e44134c01945?
# XbSilo-DEBUG: 0.04ms      compile 17ec3c8c314ec8113064a5fda807e44134c01945
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.04ms      compile 17ec3c8c314ec8113064a5fda807e44134c01945
# XbSilo-DEBUG: 0.11ms      get size nodetab
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.11ms      get size nodetab
# XbSilo-DEBUG: 0.01ms      adding strtab element
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.01ms      adding strtab element
# XbSilo-DEBUG: 0.00ms      adding strtab attr name
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.00ms      adding strtab attr name
# XbSilo-DEBUG: 0.00ms      adding strtab attr value
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.00ms      adding strtab attr value
# XbSilo-DEBUG: 0.00ms      adding strtab text
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.00ms      adding strtab text
# XbSilo-DEBUG: 0.01ms      writing nodetab
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.01ms      writing nodetab
# XbSilo-DEBUG: 0.00ms      fixing ->parent and ->next
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.00ms      fixing ->parent and ->next
# XbSilo-DEBUG: 0.00ms      appending strtab
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.00ms      appending strtab
# XbSilo-DEBUG: 0.01ms      parse blob
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.01ms      parse blob
# XbSilo-DEBUG: 0.35ms      save file
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.35ms      save file
# XbSilo-DEBUG: 0.01ms      parse blob
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.595: 0.01ms      parse blob
# XbSilo-DEBUG: 0.25ms      loaded file
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.596: 0.25ms      loaded file
# XbSilo-DEBUG: /build/temp.xmlb changed, invalidating
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: /build/temp.xmlb changed, invalidating
# XbSilo-DEBUG: /build/temp.xmlb changed, invalidating
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: /build/temp.xmlb changed, invalidating
# XbSilo-DEBUG: attempting to load /build/temp.xmlb
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: attempting to load /build/temp.xmlb
# XbSilo-DEBUG: failed to load silo: blob too small
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: failed to load silo: blob too small
# XbSilo-DEBUG: compiling 17ec3c8c314ec8113064a5fda807e44134c01945?
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: compiling 17ec3c8c314ec8113064a5fda807e44134c01945?
# XbSilo-DEBUG: 0.01ms      compile 17ec3c8c314ec8113064a5fda807e44134c01945
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.01ms      compile 17ec3c8c314ec8113064a5fda807e44134c01945
# XbSilo-DEBUG: 0.12ms      get size nodetab
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.12ms      get size nodetab
# XbSilo-DEBUG: 0.00ms      adding strtab element
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      adding strtab element
# XbSilo-DEBUG: 0.00ms      adding strtab attr name
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      adding strtab attr name
# XbSilo-DEBUG: 0.00ms      adding strtab attr value
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      adding strtab attr value
# XbSilo-DEBUG: 0.00ms      adding strtab text
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      adding strtab text
# XbSilo-DEBUG: 0.00ms      writing nodetab
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      writing nodetab
# XbSilo-DEBUG: 0.00ms      fixing ->parent and ->next
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      fixing ->parent and ->next
# XbSilo-DEBUG: 0.00ms      appending strtab
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      appending strtab
# XbSilo-DEBUG: 0.00ms      parse blob
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.00ms      parse blob
# XbSilo-DEBUG: 0.07ms      save file
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.07ms      save file
# XbSilo-DEBUG: 0.01ms      parse blob
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.01ms      parse blob
# XbSilo-DEBUG: 0.06ms      loaded file
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.06ms      loaded file
# XbSilo-DEBUG: attempting to load /build/temp.xmlb
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: attempting to load /build/temp.xmlb
# XbSilo-DEBUG: 0.01ms      parse blob
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.01ms      parse blob
# XbSilo-DEBUG: 0.05ms      loaded file
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.597: 0.05ms      loaded file
# XbSilo-DEBUG: file: 7e59bd1b-08d2-8f8c-6eac-c055b280dca3, current:7e59bd1b-08d2-8f8c-6eac-c055b280dca3, cached: 7e59bd1b-08d2-8f8c-6eac-c055b280dca3
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.598: file: 7e59bd1b-08d2-8f8c-6eac-c055b280dca3, current:7e59bd1b-08d2-8f8c-6eac-c055b280dca3, cached: 7e59bd1b-08d2-8f8c-6eac-c055b280dca3
# XbSilo-DEBUG: returning unchanged silo
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.598: returning unchanged silo
# XbSilo-DEBUG: attempting to load /build/temp.xmlb
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.598: attempting to load /build/temp.xmlb
# XbSilo-DEBUG: file: 7e59bd1b-08d2-8f8c-6eac-c055b280dca3, current:7e59bd1b-08d2-8f8c-6eac-c055b280dca3, cached: (null)
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.598: file: 7e59bd1b-08d2-8f8c-6eac-c055b280dca3, current:7e59bd1b-08d2-8f8c-6eac-c055b280dca3, cached: (null)
# XbSilo-DEBUG: loading silo with file contents
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.598: loading silo with file contents
ok 14 /libxmlb/builder{ensure}
# XbSilo-DEBUG: attempting to load /build/temp.xmlb
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.599: attempting to load /build/temp.xmlb
# XbSilo-DEBUG: failed to load silo: Failed to open file ?/build/temp.xmlb?: open() failed: No such file or directory
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.599: failed to load silo: Failed to open file ?/build/temp.xmlb?: open() failed: No such file or directory
# XbSilo-DEBUG: compiling /build/temp.xml:ctime=1604698902.597010?
(/build/source/build/src/xb-self-test:1270): XbSilo-DEBUG: 21:41:42.600: compiling /build/temp.xml:ctime=1604698902.597010?
-------

Full log written to /build/source/build/meson-logs/testlog.txt
FAILED: meson-test 
/nix/store/zpszcg5vhrb6qa8ha0s7ycfmk5s38faf-meson-0.55.3/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
builder for '/nix/store/mx67hjfblv1cvzha67xnwsmgxfi8qdqi-libxmlb-0.2.1.drv' failed with exit code 1
cannot build derivation '/nix/store/7jqk5w7iv3lf9b3l3zf9qs3ny7xxjbll-fwupd-1.4.6.drv': 1 dependencies couldn't be built
building '/nix/store/jzwq7sj8r6kyc8njvc8d94snwlm3n351-python3.7-cryptography_vectors-3.2.1.drv'...
building '/nix/store/f01y43dwbn2yy8az4krq5fwzdn1lvavy-python3.8-Cython-0.29.21.drv'...
building '/nix/store/8l8bnclp2lj70vvp281ab3jk6h5cnm8s-python3.8-Pillow-7.2.0.drv'...
building '/nix/store/b7vlz634m747sj267dnckjfv2j4py3pk-python3.8-pycairo-1.18.2.drv'...
building '/nix/store/fv9lbcm3s8qahs1lh0c163fs3ifyvfxx-python3.8-pyclipper-1.2.0.drv'...
building '/nix/store/xr831szyrchv2847irx6z86nhysk099z-python3.8-pyftpdlib-1.5.6.drv'...
building '/nix/store/4aw0jik6ajp1d2prwwdwz6liqdmiy60a-python3.8-pytest-randomly-3.4.1.drv'...
cannot build derivation '/nix/store/4xfx1b1xj6v51j1v00gj5mcp391qyznz-etc.drv': 1 dependencies couldn't be built
building '/nix/store/cvqcb4c4p3gkapyb9alyp2zvxbpr9261-qt-env-vars.patch.drv'...
building '/nix/store/i9gz6d1x77b1pbamvvawmp7ss7i5s81l-qttools-5.14.2.drv'...
building '/nix/store/m2ly7sf0qwavhp7x7x3b9406r5r6rr31-site.cfg.drv'...
building '/nix/store/b3nrmgw5cg1sixv43knkiyn8fzrpi182-spice-0.14.2.drv'...
building '/nix/store/42z3gjg941q0jncz145fbsc1pb5nf49n-stage-2-init.sh.drv'...
cannot build derivation '/nix/store/7qpz7hnr5c8g1agjs8ra60m3whgm6vdz-system-path.drv': 1 dependencies couldn't be built
building '/nix/store/c8jy38im1dgrbimkwb77aanbc408ybdg-tk-8.6.9.drv'...
building '/nix/store/5bm7ndw5va4vvi7f79f4b69smsaz9qb1-typed-process-0.2.6.0.drv'...
building '/nix/store/43461nk9c9zv8kgi0afzg0rj972pjdqa-udev-rules.drv'...
cannot build derivation '/nix/store/n5p2i8fixizfn61ms15mradna23l46hb-nixos-system-rw-wenzel-nixos-laptop-21.03pre-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n5p2i8fixizfn61ms15mradna23l46hb-nixos-system-rw-wenzel-nixos-laptop-21.03pre-git.drv' failed
```
