From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lua: support non-Darwin non-Linux OSes; clean up
Date: Mon, 19 Apr 2021 12:17:07 +0000
Message-ID: <119860.c822421314@nixpkgs.nixlore.dev>
In-Reply-To: <119860@nixpkgs.nixlore.dev>
References: <119860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119860#issuecomment-822421314
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119860` at 9c2b5350 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  60 packages marked as broken and skipped:

- bareos
- clickshare-csc1
- dockbarx
- gnunet-gtk
- grass
- hydrus
- libsForQt512.discover
- libsForQt512.elisa
- libsForQt512.phonon-backend-vlc
- libsForQt514.discover
- ...

  248 packages failed to build:

- alpine-make-vm-image <https://gist.github.com/431f900ce0f9dfe26b6c3dd818f41632>
- apk-tools <https://gist.github.com/328edc75d4c6fc07d3fada1b2fa75fb1>
- lua51Packages.alt-getopt <https://gist.github.com/3967b48b81f3a764998af644cea98326>
- lua51Packages.ansicolors <https://gist.github.com/a1e349054ccb1b16c0bca21dca5b91d6>
- lua51Packages.argparse <https://gist.github.com/75024f4e6d0f8a3138a8f30762f7a798>
- lua51Packages.basexx <https://gist.github.com/f23dbe111a9e0ddb3bb763aadf150f47>
- lua51Packages.binaryheap <https://gist.github.com/0a8c18bec3c287573b251e36c30acbbe>
- lua51Packages.bit32 <https://gist.github.com/b1f5909a758ac4c298348fd1d2f05e48>
- lua51Packages.busted <https://gist.github.com/1a586e79e2d09f0d5f961f6dffcb8705>
- lua51Packages.cassowary <https://gist.github.com/8ca9c38dc2050cc09fc136b29a2afbf3>
- lua51Packages.cjson <https://gist.github.com/ee99e8f7ddafff157fbdecb07732e0c0>
- lua51Packages.compat53 <https://gist.github.com/d4477822865393f7728db0f4f2b30c0f>
- lua51Packages.cosmo <https://gist.github.com/ace62ec771458c91820068b985d48648>
- lua51Packages.coxpcall <https://gist.github.com/34a0edd06853a8e56062a229788819f0>
- lua51Packages.cyrussasl <https://gist.github.com/bf7d0c9ae6d09aba51abd60ab83fc46d>
- lua51Packages.dkjson <https://gist.github.com/79c85b00c54223e5d9b529a13f45ee58>
- lua51Packages.fifo <https://gist.github.com/c5b99fa79b3675c7b92fa21ec6ae2368>
- lua51Packages.inspect <https://gist.github.com/7037a3c906cf292d432d7bbddb6f418a>
- lua51Packages.ldbus <https://gist.github.com/80f277c938952749cf0e1107e48bd0d7>
- lua51Packages.ldoc <https://gist.github.com/4983c310e762d77c6f690aae6f2d9ef5>
- lua51Packages.lgi <https://gist.github.com/e2555545390064c47826cf2013208dc5>
- lua51Packages.linenoise <https://gist.github.com/06447041bf9a6180ee10a08126c695c7>
- lua51Packages.ljsyscall <https://gist.github.com/9d0a0ce1033bf8d64b5ce9cf34db58f6>
- lua51Packages.lpeg <https://gist.github.com/5769dc9375ec0faaee99947bd090f9ae>
- lua51Packages.lpeg_patterns <https://gist.github.com/4fda3e960ce7430c6cf8203a14a2426c>
- lua51Packages.lpeglabel <https://gist.github.com/2db884390c109de8653f43d51d5dc729>
- lua51Packages.lpty <https://gist.github.com/7a20019b2cf03d4fdf92e748463de5dc>
- lua51Packages.lrexlib-gnu <https://gist.github.com/82d60165123270824e18f23c50d3c36d>
- lua51Packages.lrexlib-pcre <https://gist.github.com/b84c72ea1fe36fefcbebee3dcf6b9e8b>
- lua51Packages.lrexlib-posix <https://gist.github.com/9a517340218d6be0bdd76d7120469df8>
- lua51Packages.ltermbox <https://gist.github.com/c8f082390f0568ffb6ccdd5282e94041>
- lua51Packages.lua-cmsgpack <https://gist.github.com/d9bc3689a0f187a8e6429f5484c8c818>
- lua51Packages.lua-iconv <https://gist.github.com/b9c525f637b0a358e9df4976bbe03f3b>
- lua51Packages.lua-lsp <https://gist.github.com/b13e4cac2840c9a14b392445a87d8cd8>
- lua51Packages.lua-messagepack <https://gist.github.com/c8d232fdf1db25d08ae8aba2f900379e>
- lua51Packages.lua-resty-http <https://gist.github.com/83a38ab147cdd06ea80da6cdf243a90f>
- lua51Packages.lua-resty-jwt <https://gist.github.com/cccb9f73f53aa8e08d60a480045ee301>
- lua51Packages.lua-resty-openidc <https://gist.github.com/9bd31e91946ae8f1a0891499807c6c00>
- lua51Packages.lua-resty-openssl <https://gist.github.com/792bc95fb3a07f6010f403b7f4e0a9b8>
- lua51Packages.lua-resty-session <https://gist.github.com/7a856a5473de0cb94807c884e437b02f>
- lua51Packages.lua-term <https://gist.github.com/213a733f5476054cb58a23494a80b934>
- lua51Packages.lua-toml <https://gist.github.com/12d0dd50d97eba039042b4710aa86176>
- lua51Packages.lua-yajl <https://gist.github.com/9926625c2906e8731234ab1c9de09b83>
- lua51Packages.lua-zlib <https://gist.github.com/0a1428cc75238fdd66c1da6f2502e1a0>
- lua51Packages.lua_cliargs <https://gist.github.com/14fd48cb506ed4970a8d7b7cd68f1d43>
- lua51Packages.luabitop <https://gist.github.com/e264e96c592d20876720885a1b55e3a7>
- lua51Packages.luacheck <https://gist.github.com/ab9547a78aec25cca86b913570177bda>
- lua51Packages.luacov <https://gist.github.com/13895485b2bb61b020a9344854687476>
- lua51Packages.luadbi <https://gist.github.com/b4fe541cfec47b3ff63254fa82451e73>
- lua51Packages.luadbi-postgresql <https://gist.github.com/57f87480e5b56ee4b68682eb0f1cc4fb>
- lua51Packages.luadbi-sqlite3 <https://gist.github.com/2514bf51f2ee33b0237151a31db59322>
- lua51Packages.luadoc <https://gist.github.com/68dc714b41c84a6bc76efd11c3ea0226>
- lua51Packages.luaepnf <https://gist.github.com/a370b42e7f80a19b78b9cb86fbfbb12d>
- lua51Packages.luaevent <https://gist.github.com/73370fc92a97197386bc4cf379e37947>
- lua51Packages.luaexpat <https://gist.github.com/3ae78e693994349e55db173ddd1ae79d>
- lua51Packages.luaffi <https://gist.github.com/a48f631eedb2435cca9241e72dd31533>
- lua51Packages.luafilesystem <https://gist.github.com/ab70ee1445879d049b9434feda3b3d63>
- lua51Packages.lualogging <https://gist.github.com/9aafe99ce34369eb223e57d37c251a2f>
- lua51Packages.luaossl <https://gist.github.com/bf300ba31482ab16eabbe5a94f4d4edf>
- lua51Packages.luaposix <https://gist.github.com/f5527832328f0dfe76189d3cad415af0>
- lua51Packages.luarepl <https://gist.github.com/aeb2d0316985f9d561ab952829028aa6>
- lua51Packages.luarocks <https://gist.github.com/22ca272cf0780e97e2761b6e70dbdf2d>
- lua51Packages.luarocks-nix <https://gist.github.com/2be3efb882eb7c0b7df94568b16ca7b8>
- lua51Packages.luasec <https://gist.github.com/8513dbe2f98d7fa7e16bc557b0bbf552>
- lua51Packages.luasocket <https://gist.github.com/134bcbc88df0a445cf3a48611e2405fa>
- lua51Packages.luasql-sqlite3 <https://gist.github.com/2327ab4aeded88866076c9a4dc76e253>
- lua51Packages.luassert <https://gist.github.com/598e5ec15f3d0b0f1af74bc0802e3ddd>
- lua51Packages.luasystem <https://gist.github.com/21fc7699babb5c2a2ab2274fb10400bb>
- lua51Packages.luautf8 <https://gist.github.com/c9d19ba6b76ae23a475c39105c25ed8f>
- lua51Packages.luuid <https://gist.github.com/fcb10421b87f11db81ac51395eb108d9>
- lua51Packages.luv <https://gist.github.com/bfe186670dcd48c6ccdfacd1ce674210>
- lua51Packages.lyaml <https://gist.github.com/5c3f851373ee5816328a61c29ca786c6>
- lua51Packages.markdown <https://gist.github.com/8535cc5e6bd0d907de7fdd9f77082cdc>
- lua51Packages.mediator_lua <https://gist.github.com/cae280025bd0fd3205fe8f88256bb849>
- lua51Packages.moonscript <https://gist.github.com/6ebba955a79d5dbfd253cccd3e26d546>
- lua51Packages.mpack <https://gist.github.com/6434f875a108cbd016e72efef465808f>
- lua51Packages.nvim-client <https://gist.github.com/88440d1f18382fd4444b56ddb6eefc44>
- lua51Packages.penlight <https://gist.github.com/510678a95a77c467669d060ee244e6e0>
- lua51Packages.readline <https://gist.github.com/3dfb86d078376a5148e3f3097f0b5ae9>
- lua51Packages.say <https://gist.github.com/16c17f0dc6164f41664cb50558c960af>
- lua51Packages.std__debug <https://gist.github.com/04abde3649b16ff98678f27da2e911d1>
- lua51Packages.std_normalize <https://gist.github.com/d9184ba10f1cdd6550ca99dca4644710>
- lua51Packages.stdlib <https://gist.github.com/0733f242f8125a73518ddfebf5b313b0>
- lua51Packages.vstruct <https://gist.github.com/30662c080c75d2b2c52024a7148317ad>
- luaPackages.alt-getopt <https://gist.github.com/821a5f2f4be1db2d98af638ffb56324c> (lua52Packages.alt-getopt)
- luaPackages.ansicolors <https://gist.github.com/611143a789251e6942215710786474be> (lua52Packages.ansicolors)
- luaPackages.argparse <https://gist.github.com/0e8930b3f58452c29b2c3b9dc8972e68> (lua52Packages.argparse)
- luaPackages.basexx <https://gist.github.com/fe61936dd75811ed22c842283fb50a1f> (lua52Packages.basexx)
- luaPackages.binaryheap <https://gist.github.com/77b76edc68b9eab30bb152f1295690d2> (lua52Packages.binaryheap)
- luaPackages.bit32 <https://gist.github.com/d4d2ae3d444cfda3200f4de9f6eae251> (lua52Packages.bit32)
- luaPackages.busted <https://gist.github.com/e7bd7673e72d6dad7b45f9562c42d5f5> (lua52Packages.busted)
- luaPackages.cassowary <https://gist.github.com/96c13c63444cec01f2ccdd956095c043> (lua52Packages.cassowary)
- luaPackages.cjson <https://gist.github.com/0aa9b8a2945a31091f0f5275579e1e79> (lua52Packages.cjson)
- luaPackages.compat53 <https://gist.github.com/49a1cb76249851ba87695f36b0e0a2b9> (lua52Packages.compat53)
- luaPackages.cosmo <https://gist.github.com/e05bdbe7b787a9cf0fbf7913a191cd8a> (lua52Packages.cosmo)
- luaPackages.coxpcall <https://gist.github.com/1b0808e4001d385e1d7abd75028d6747> (lua52Packages.coxpcall)
- luaPackages.cqueues <https://gist.github.com/721e7aa287fb5cb0356e856003496eb4> (lua52Packages.cqueues)
- luaPackages.cyrussasl <https://gist.github.com/3591067859e94776bf35987c93624ee9> (lua52Packages.cyrussasl)
- luaPackages.dkjson <https://gist.github.com/5dddddb9ea001ac85d1722f9f6529812> (lua52Packages.dkjson)
- luaPackages.fifo <https://gist.github.com/3c35227ff16bfa6e8d255fb6487dfd84> (lua52Packages.fifo)
- luaPackages.http <https://gist.github.com/a9e694f052e150d0d718bc1812143b25> (lua52Packages.http)
- luaPackages.inspect <https://gist.github.com/989f9f54e18deffd53a17b490e7d3cc5> (lua52Packages.inspect)
- luaPackages.ldbus <https://gist.github.com/90e7eb9ab5623fa2442e721c54ea02ba> (lua52Packages.ldbus)
- luaPackages.ldoc <https://gist.github.com/696312c9223ce31179f364513d108a3e> (lua52Packages.ldoc)
- luaPackages.lgi <https://gist.github.com/26e1d2cffca4ade39d7a81087cf5831b> (lua52Packages.lgi)
- luaPackages.linenoise <https://gist.github.com/b70ff37a066001a7ebc85d98a69111b8> (lua52Packages.linenoise)
- luaPackages.ljsyscall <https://gist.github.com/8772ea0d845feca35f93dee4a43e9bb3> (lua52Packages.ljsyscall)
- luaPackages.lpeg <https://gist.github.com/817be329aae6cc5db95f3926ef8f71cb> (lua52Packages.lpeg)
- luaPackages.lpeg_patterns <https://gist.github.com/7270955b0418ef02950c6adc66f9bb2e> (lua52Packages.lpeg_patterns)
- luaPackages.lpeglabel <https://gist.github.com/558879bd621cf272fb2c2e14870be474> (lua52Packages.lpeglabel)
- luaPackages.lpty <https://gist.github.com/92ef06a7addaf12b2ea577241c81b619> (lua52Packages.lpty)
- luaPackages.lrexlib-gnu <https://gist.github.com/74bff9212bef19d70c1af6c55512774d> (lua52Packages.lrexlib-gnu)
- luaPackages.lrexlib-pcre <https://gist.github.com/b0826e931642bfd0964e44afa12b4a6f> (lua52Packages.lrexlib-pcre)
- luaPackages.lrexlib-posix <https://gist.github.com/5fab8d91a1b606b224109c2d56cc874a> (lua52Packages.lrexlib-posix)
- luaPackages.lua-cmsgpack <https://gist.github.com/be378c33f07d5fcc26bc8858b4dcb859> (lua52Packages.lua-cmsgpack)
- luaPackages.lua-iconv <https://gist.github.com/d8aa9489978a37149bfb577844ca7058> (lua52Packages.lua-iconv)
- luaPackages.lua-lsp <https://gist.github.com/b8f1f93dd8771d49386502103ae0ceee> (lua52Packages.lua-lsp)
- luaPackages.lua-messagepack <https://gist.github.com/92c68ede4d4003641efd2dacc768021a> (lua52Packages.lua-messagepack)
- luaPackages.lua-resty-http <https://gist.github.com/e4437a2052a1ea906cc716d3c0c5318b> (lua52Packages.lua-resty-http)
- luaPackages.lua-resty-jwt <https://gist.github.com/41cee4b5150fb8fa50fb62df7927d131> (lua52Packages.lua-resty-jwt)
- luaPackages.lua-resty-openidc <https://gist.github.com/a78b6b9fd06ca50b10db1a496d3e6607> (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-openssl <https://gist.github.com/3e6391315ff16f7f5c35b7c257c335d5> (lua52Packages.lua-resty-openssl)
- luaPackages.lua-resty-session <https://gist.github.com/7c12ac43e0f69d0fdf188444cbd32750> (lua52Packages.lua-resty-session)
- luaPackages.lua-term <https://gist.github.com/48e7c3241ae41130b2ab9195cf48929c> (lua52Packages.lua-term)
- luaPackages.lua-toml <https://gist.github.com/97ed28eaf41d99740d88a0a7821e7316> (lua52Packages.lua-toml)
- luaPackages.lua-yajl <https://gist.github.com/dfbe798735a518e64a641597a80c9e53> (lua52Packages.lua-yajl)
- luaPackages.lua-zlib <https://gist.github.com/333e7d4222430d7f94d1e5660e12943c> (lua52Packages.lua-zlib)
- luaPackages.lua_cliargs <https://gist.github.com/974378f4be9a28e3aeb6fd50353f54ce> (lua52Packages.lua_cliargs)
- luaPackages.luabitop <https://gist.github.com/423cc19f6564e4c6fd96a8deb13b07e9> (lua52Packages.luabitop)
- luaPackages.luacheck <https://gist.github.com/ceb7183c4d544cadb8a83353741dca4d> (lua52Packages.luacheck)
- luaPackages.luacov <https://gist.github.com/5cf8fa0de47a9afbc1ff58d3646a5295> (lua52Packages.luacov)
- luaPackages.luadbi <https://gist.github.com/de2d907c83ad06eb7f69edf7df920c63> (lua52Packages.luadbi)
- luaPackages.luadbi-postgresql <https://gist.github.com/1eb0659ebaadbbd4b0de4214a57ad2f9> (lua52Packages.luadbi-postgresql)
- luaPackages.luadbi-sqlite3 <https://gist.github.com/06fd4a9844c1fde554b87cf1c0a8aaac> (lua52Packages.luadbi-sqlite3)
- luaPackages.luadoc <https://gist.github.com/36050949916362bbfe676024e269cfb6> (lua52Packages.luadoc)
- luaPackages.luaepnf <https://gist.github.com/f6411e310bb0b52d77d42c624d34443e> (lua52Packages.luaepnf)
- luaPackages.luaevent <https://gist.github.com/bb861a346c0a637b83f948483b024dc0> (lua52Packages.luaevent)
- luaPackages.luaexpat <https://gist.github.com/674977ad1a8a18981f54d0a3362519e1> (lua52Packages.luaexpat)
- luaPackages.luaffi <https://gist.github.com/5012a4cb26d572bdc2b91a7193d44f43> (lua52Packages.luaffi)
- luaPackages.luafilesystem <https://gist.github.com/4b0d365a76283c989027f4332f98d3f6> (lua52Packages.luafilesystem)
- luaPackages.lualogging <https://gist.github.com/c5790b696050756a0f2850606d81f8e4> (lua52Packages.lualogging)
- luaPackages.luaossl <https://gist.github.com/f2047ecfbb847a4f52b2f81a7b74284a> (lua52Packages.luaossl)
- luaPackages.luaposix <https://gist.github.com/d1502c37ccb627a68ef30a51beb3838d> (lua52Packages.luaposix)
- luaPackages.luarepl <https://gist.github.com/e96ccdecc6497d6aa634d8fac1a57f8e> (lua52Packages.luarepl)
- luarocks <https://gist.github.com/4e0b075e3e5e838b064b4cc52246d3f8> (luaPackages.luarocks)
- luarocks-nix <https://gist.github.com/2b840bf1b42819f6fe005e95ddb9d2ef> (luaPackages.luarocks-nix)
- luaPackages.luasec <https://gist.github.com/2864f0a7514eea22b3fb47a9aab48428> (lua52Packages.luasec)
- luaPackages.luasocket <https://gist.github.com/804754ad50d7785dd2153d693fae18eb> (lua52Packages.luasocket)
- luaPackages.luasql-sqlite3 <https://gist.github.com/4d01022f6fe61f31fb01e9619297207b> (lua52Packages.luasql-sqlite3)
- luaPackages.luassert <https://gist.github.com/480da8c57f42b2a2e280c8cdb6200756> (lua52Packages.luassert)
- luaPackages.luasystem <https://gist.github.com/e539d70d4e7355652f3c5475474ca6db> (lua52Packages.luasystem)
- luaPackages.luautf8 <https://gist.github.com/bfec6c60ba5d8fb58792ee0aa07d6d6c> (lua52Packages.luautf8)
- luaPackages.luuid <https://gist.github.com/2a6e428f6a7d72e759aaf0e234ea25d0> (lua52Packages.luuid)
- luaPackages.luv <https://gist.github.com/fa74f41508ea1f1b898421cf41d870a5> (lua52Packages.luv)
- luaPackages.lyaml <https://gist.github.com/954d1190181d7fb81b42d5654ec40b15> (lua52Packages.lyaml)
- luaPackages.markdown <https://gist.github.com/f331cb4ab1cadbf9aedbee2519bf5509> (lua52Packages.markdown)
- luaPackages.mediator_lua <https://gist.github.com/2d818894bce672523bf62c13b717fe84> (lua52Packages.mediator_lua)
- luaPackages.moonscript <https://gist.github.com/20eea2aadd0de84fe5f4056d43edd22f> (lua52Packages.moonscript)
- luaPackages.mpack <https://gist.github.com/73b61688ae39da3613d5cb53a4df05a3> (lua52Packages.mpack)
- luaPackages.nvim-client <https://gist.github.com/fa9e6df9be5fd3f725236ec02cc1230b> (lua52Packages.nvim-client)
- luaPackages.penlight <https://gist.github.com/7ff6746fa92cfb50a999bc9d235c9e88> (lua52Packages.penlight)
- luaPackages.readline <https://gist.github.com/7a4994c4fd1d9ef501203ecb1a6bf83f> (lua52Packages.readline)
- luaPackages.say <https://gist.github.com/d5a59b84cc5ace9c75995276a0ddc652> (lua52Packages.say)
- luaPackages.std__debug <https://gist.github.com/2f2a29c849f81f21869443f90dcc8fd1> (lua52Packages.std__debug)
- luaPackages.std_normalize <https://gist.github.com/7ab25924f252a46522a54f19833d85c5> (lua52Packages.std_normalize)
- luaPackages.stdlib <https://gist.github.com/173a670fcd158fc56809dd5aa6a4195f> (lua52Packages.stdlib)
- luaPackages.vstruct <https://gist.github.com/d3a69475593bde1d3971dff41ee3e835> (lua52Packages.vstruct)
- lua53Packages.alt-getopt <https://gist.github.com/97cb2a2d445510a083b1e4281ca748ee>
- lua53Packages.ansicolors <https://gist.github.com/71387cfc10275b5455e98df01fb1f79d>
- lua53Packages.argparse <https://gist.github.com/697cc1cf8874fa409e81fcdc50237bdf>
- lua53Packages.basexx <https://gist.github.com/7a87d180368d803b6114cd776141442a>
- lua53Packages.binaryheap <https://gist.github.com/5718e96719fd8e4057bddbffe55d8777>
- lua53Packages.bit32 <https://gist.github.com/938e96613388afb143304c0fb0cdbdb7>
- lua53Packages.busted <https://gist.github.com/c0a53478a5304b5f5926b21c1e929084>
- lua53Packages.cassowary <https://gist.github.com/d4a20c49f884f0b77c280cff17df371a>
- lua53Packages.cjson <https://gist.github.com/8937f8bb61ea7d89d0d2b42f94381812>
- lua53Packages.compat53 <https://gist.github.com/5629cb6387ee39d9e299acd39eb740c3>
- lua53Packages.cosmo <https://gist.github.com/41d3a2dd0768a05edf213803c8071b90>
- lua53Packages.coxpcall <https://gist.github.com/f899b2184a9de3cbe6bd6afb3e14046f>
- lua53Packages.cyrussasl <https://gist.github.com/0fbf7b37df7a3055a03c3c4b25874d5d>
- lua53Packages.digestif <https://gist.github.com/3aee307cdc7e84031421fee22ed29d57>
- lua53Packages.dkjson <https://gist.github.com/941a2b89d8821fbf672fa06d1272f267>
- lua53Packages.fifo <https://gist.github.com/96a07be423b2b0badcbdef4279253861>
- lua53Packages.inspect <https://gist.github.com/7dfa34a74689c12623db98574e60d3bf>
- lua53Packages.ldbus <https://gist.github.com/7903a349a9bdda33612b8a90a4934cee>
- lua53Packages.ldoc <https://gist.github.com/78e18acdf314695828f281f293b87f95>
- lua53Packages.lgi <https://gist.github.com/e54bcea80311b10d2a8f451e2edc3e8f>
- lua53Packages.linenoise <https://gist.github.com/c1251765f51d95746c453d1fe1a6fe22>
- lua53Packages.lpeg <https://gist.github.com/b83b59fa2f75df3c2bb997a259e92c4c>
- lua53Packages.lpeg_patterns <https://gist.github.com/944f5376f8fccf47b5fcd30d649726f0>
- lua53Packages.lpeglabel <https://gist.github.com/419d3956989e39a21d57031d7942d7ac>
- lua53Packages.lpty <https://gist.github.com/069c450341f934390fa7163d4d5096b3>
- lua53Packages.lrexlib-gnu <https://gist.github.com/7e4739feddb873d50485b0fc35fe9495>
- lua53Packages.lrexlib-pcre <https://gist.github.com/f4ab40f1924dd92d03c051fe1983eeb6>
- lua53Packages.lrexlib-posix <https://gist.github.com/7cccbbd4a2f151e11f0ec6e142449bc0>
- lua53Packages.lua-cmsgpack <https://gist.github.com/3603b0f52acf772fb67290b7d198f8f9>
- lua53Packages.lua-iconv <https://gist.github.com/0edd85882df2d17144dc417e797f504e>
- lua53Packages.lua-lsp <https://gist.github.com/b1dde3a471c09a4f32afd6c5f9162f5a>
- lua53Packages.lua-messagepack <https://gist.github.com/825a4132d96ea19adc6538296dcb2424>
- lua53Packages.lua-resty-http <https://gist.github.com/52103dc7fa437ff69c7ce351681e039b>
- lua53Packages.lua-resty-jwt <https://gist.github.com/abb68e9eae2a8a5bd464cd82acad31ea>
- lua53Packages.lua-resty-openidc <https://gist.github.com/ebc0894348c85cc9163ef90149f5cd29>
- lua53Packages.lua-resty-openssl <https://gist.github.com/22d0b8bc65168a8c0218a669bf31b721>
- lua53Packages.lua-resty-session <https://gist.github.com/92891073c4d7d9c6335a13b28d1d856d>
- lua53Packages.lua-term <https://gist.github.com/b3e4606a75d5b6bb1e08c4518535c06f>
- lua53Packages.lua-toml <https://gist.github.com/f44caecf95b31aa7c5ca3d6b6a401cfd>
- lua53Packages.lua-yajl <https://gist.github.com/91b4eaca6e165600e925a3e009109139>
- lua53Packages.lua-zlib <https://gist.github.com/214f9cb3f790a68164ebc9d16a561454>
- lua53Packages.lua_cliargs <https://gist.github.com/541539e26e44e64ec3d23ee42d3004e2>
- lua53Packages.luacheck <https://gist.github.com/c6c382023a0d6b31359b71470d618ae7>
- lua53Packages.luacov <https://gist.github.com/279aa021c9efa7e413b07038848993a3>
- lua53Packages.luadbi <https://gist.github.com/9aa7f66978cc118b50084f0713020753>
- lua53Packages.luadbi-postgresql <https://gist.github.com/de346dab59dc1090212ab140518b7a96>
- lua53Packages.luadbi-sqlite3 <https://gist.github.com/b7d844114b821c7a1162d438071112be>
- lua53Packages.luadoc <https://gist.github.com/ec66676966d7ca63cfc3a704b3ecee9d>
- lua53Packages.luaepnf <https://gist.github.com/eb63e2a3cb8d226d927ec97ad9e518ac>
- lua53Packages.luaevent <https://gist.github.com/a954a42c34460d5a3fe082e907575b9a>
- lua53Packages.luaexpat <https://gist.github.com/fcef2797d9be0539b1109977c2975fbf>
- lua53Packages.luaffi <https://gist.github.com/4422f1958f3b1ff5cd351338535f7a09>
- lua53Packages.luafilesystem <https://gist.github.com/7f4e8e6ecbaf684a214a0c80b776b2a2>
- lua53Packages.lualogging <https://gist.github.com/505961740ee12358e5e9f3a63458e1fd>
- lua53Packages.luaossl <https://gist.github.com/101cef79f2fb80a87faffb8ae264300d>
- lua53Packages.luaposix <https://gist.github.com/f843292af1c82ce5c7a0b0f5dcbf9fc6>
- lua53Packages.luarepl <https://gist.github.com/663ea6b6fe7893998c4d16ba465e24c4>
- lua53Packages.luarocks <https://gist.github.com/3d73fc123a8c3d1c2a3b594de61b241c>
- lua53Packages.luarocks-nix <https://gist.github.com/81d945a9acf61e782887d9fd4778c613>
- lua53Packages.luasec <https://gist.github.com/d7963659926bcf763f2c26d6adc42f24>
- lua53Packages.luasocket <https://gist.github.com/917b651f72300747c48988896b56231b>
- lua53Packages.luasql-sqlite3 <https://gist.github.com/d007d3d6b3bb2ab9a27e13486dd84932>
- lua53Packages.luassert <https://gist.github.com/e06ad90f77ef4b574992e3e05e3a28a9>
- lua53Packages.luasystem <https://gist.github.com/a26ec610e9c4e3a411f0675b0c351d0b>
- lua53Packages.luautf8 <https://gist.github.com/0f211c9f34aae0971556cc034694680e>
- lua53Packages.luuid <https://gist.github.com/888d83aaf8d26de83c1a2190117fc20c>
- lua53Packages.luv <https://gist.github.com/7f32e5ecdd89eac01ed082394d33b0d1>
- lua53Packages.lyaml <https://gist.github.com/1ee0e364e046f25475951f0a546b096a>
- lua53Packages.markdown <https://gist.github.com/7eb1ce2a230e1d18b0790f50f4de5da9>
- lua53Packages.mediator_lua <https://gist.github.com/42081e42a528aba5d28a7e8c6b2baf4f>
- lua53Packages.moonscript <https://gist.github.com/4d44bf641f5f1b212b26c4f493ac323a>
- lua53Packages.mpack <https://gist.github.com/5900d47e18aa6e810392e8b1ed3d67d9>
- lua53Packages.nvim-client <https://gist.github.com/9f09d4dacaeaeb31ab431e050e46ae49>
- lua53Packages.penlight <https://gist.github.com/f71b83f728eeac44002285c733db587e>
- lua53Packages.readline <https://gist.github.com/c07f715a82be05207411426dbd19aef6>
- lua53Packages.say <https://gist.github.com/a31678e6764251c72beb733d3d127952>
- lua53Packages.std__debug <https://gist.github.com/94f079cfc8b0168d69335eb8bdae8cfc>
- lua53Packages.std_normalize <https://gist.github.com/65fc1ea53ad34cea651f66bafbccfbcb>
- lua53Packages.stdlib <https://gist.github.com/cad4c07d9319ae20b2514114f44fcf08>
- prosody <https://gist.github.com/61563a481393088b4a2f6deff0a51ae0>
- z-lua <https://gist.github.com/a56ce2065e0734a24096c69af01ddba7>

  550 packages skipped due to time constraints:

- EBTKS
- _90secondportraits
- adapta-gtk-theme
- aegisub
- alephone
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- ...

  27 packages built successfully:

- dell-530cdn
- gutenprintBin
- highlight
- imapfilter
- kakounePlugins.quickscope-kak
- lite
- lsyncd
- lua (lua5 ,lua5_2_compat)
- lua5_1 (lua51Packages.lua)
- lua51Packages.luxio
- lua51Packages.vicious
- lua51Packages.wrapLua
- lua5_2 (lua52Packages.lua ,luaPackages.lua)
- luaPackages.luxio (lua52Packages.luxio)
- luaPackages.vicious (lua52Packages.vicious)
- luaPackages.wrapLua (lua52Packages.wrapLua)
- lua5_3 (lua53Packages.lua)
- lua53Packages.luxio
- lua53Packages.vicious
- lua53Packages.wrapLua
- lua5_3_compat
- lua5_4
- lua5_4_compat
- nice-dcv-client
- perl532Packages.RPM2
- rpm (python38Packages.rpm)
- toluapp

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/interpreters/lua-5/interpreter.nix:112:3:
```
    |
112 |   meta = {
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
