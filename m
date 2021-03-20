From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas: apply patch to prevent SIGILL on aarch64
Date: Sat, 20 Mar 2021 03:38:26 +0000
Message-ID: <117004.c803237693@nixpkgs.nixlore.dev>
In-Reply-To: <117004@nixpkgs.nixlore.dev>
References: <117004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117004#issuecomment-803237693
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117004` at ccf5c6c2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  192 packages marked as broken and skipped:

- bareos
- blastem
- bonfire
- cassandra_2_1
- cassandra_2_2
- clmagma
- coq_8_5
- coq_8_6
- deeptools
- forge
- ...

  4 packages failed to build (new failures):

- python38Packages.hickle <https://gist.github.com/a06a478afd327a1b6ba244ef4a877108>
- python38Packages.pydicom <https://gist.github.com/9a49a914de34f0724ec870892eea354a>
- python39Packages.hickle <https://gist.github.com/314f29b76ee46cc0ae60988f7d7ab30b>
- python39Packages.pydicom <https://gist.github.com/fb3595f6f82512a0c1c9ee46f160c280>

  2390 packages skipped due to time constraints:

- MIDIVisualizer
- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- almanah
- ...

  122 packages built successfully:

- arpack <https://gist.github.com/d81dd015249c7218115bc83b0307fc3c>
- black <https://gist.github.com/2cdd6b6c075ebff451bb922c503f20bd> (python38Packages.black)
- blas <https://gist.github.com/94d15baab631f715ab54980dd009191a>
- csdp <https://gist.github.com/4582b5ed0c51f26436a3495c6411879e>
- lapack <https://gist.github.com/3e204236f6b6e01e032de29ce2840377>
- openblas (openblasCompat)
- python38Packages.Rtree <https://gist.github.com/66da59ce6df3b1b18ca370b8e241a40f>
- python38Packages.aiohttp <https://gist.github.com/274d22958b0355c9382358eb75c8aecb>
- python38Packages.aiohttp-cors <https://gist.github.com/a8357037d93d6470c169cdfe0ddd6b01>
- python38Packages.arrayqueues <https://gist.github.com/0fc74a96efed5aa4dc7d61c4b057ffbf>
- python38Packages.backports_functools_lru_cache <https://gist.github.com/8a6365b55a38ff3ec8255e8b38aadb72>
- python38Packages.bokeh <https://gist.github.com/f68fd0de1f1523a500ea295cea596ed5>
- python38Packages.boto <https://gist.github.com/0299de50910ba8ec6046c96c42c43712>
- python38Packages.bottleneck <https://gist.github.com/dd99059aa35fd5f0a4226dc5b2685389>
- python38Packages.brotlipy <https://gist.github.com/6aa6b4acbc04e6a8e6ed87d8abfd996e>
- python38Packages.cheroot <https://gist.github.com/2cd055ed22da02ca9dc55f15c3e8a515>
- python38Packages.colorcet <https://gist.github.com/4ea338e1c7aee7c2adfba6a32985f931>
- python38Packages.colorspacious <https://gist.github.com/0ea862af105f21f1570eb3bc4280117e>
- python38Packages.construct <https://gist.github.com/673edabbcfaa6302d35dcf514b1a3ed4>
- python38Packages.emcee <https://gist.github.com/0bb615a7c08fba8a985b6fa1dee81e13>
- python38Packages.fsspec <https://gist.github.com/7b41d4e97b8124d5e090e109805e35dd>
- python38Packages.google-api-core <https://gist.github.com/990a188b999a4d4e6b9aba0bb26949fe>
- python38Packages.google-auth <https://gist.github.com/73ede44f2c015f058d3df46ff817f404>
- python38Packages.google-auth-oauthlib <https://gist.github.com/60fe6fb071f8280f8a0bf15727b63d6f>
- python38Packages.h5py <https://gist.github.com/0d981d1d44837f4e5c080ce26a0d738b>
- python38Packages.httplib2 <https://gist.github.com/5c7099e48d8a11e1a34c6fb4f77c9546>
- python38Packages.httpretty <https://gist.github.com/172f8931b0300c1e5ad1709bee743caf>
- python38Packages.imagecodecs-lite <https://gist.github.com/350e48707d9f24d0dd8045e681202513>
- python38Packages.imageio <https://gist.github.com/4e019f06b8e1b84b31f60003168437b2>
- python38Packages.jaraco_collections <https://gist.github.com/7e2012edc314cc6d2a03ed13c9fef124>
- python38Packages.jaraco_functools <https://gist.github.com/00d166990288ea008cad09a034ab3ce5>
- python38Packages.jaraco_text <https://gist.github.com/0b2c59f1252215d74659cbf61d47e9ac>
- python38Packages.keras-applications <https://gist.github.com/91a3047b338a45936e031f4fd6efa88a>
- python38Packages.lightparam <https://gist.github.com/48785a33f38257174c04ec4485e0b4b5>
- python38Packages.matplotlib <https://gist.github.com/f6cee54d0df1d5ee088d0bdeff9b631f>
- python38Packages.monty <https://gist.github.com/3eb851eb0f219aaa54f9d06c8ef004d8>
- python38Packages.nose-randomly <https://gist.github.com/2fe7ec69c6fd13f1bbb6cd0ff8d58465>
- python38Packages.numba <https://gist.github.com/2f3be98f8782ab597fa66428e0bfd4db>
- python38Packages.numexpr <https://gist.github.com/3b2ff1fc67369b79aac1aa2cefc95000>
- python38Packages.numpy <https://gist.github.com/eba1a9c061f8a02778257db55c09312d>
- python38Packages.oauth2client <https://gist.github.com/32e3b398fcebbc7666a5f279795fd022>
- python38Packages.pillow <https://gist.github.com/4b62175f75808cbc1f67e2053f1cd1a4>
- python38Packages.poetry <https://gist.github.com/faee00606bbca17baa353d8c58bf051e>
- python38Packages.portend <https://gist.github.com/f3e2da021ac5bb2fab89c4b775cbbf86>
- python38Packages.pyerfa <https://gist.github.com/2be4c8881193f6d9e46d4d18fcb492c6>
- python38Packages.pyls-black <https://gist.github.com/1cae6be53030a9cc6d8ae04c305a3a00>
- python38Packages.pyopengl <https://gist.github.com/4a72cc6f65a1caf2b28f8b82c50503da>
- python38Packages.pyrr <https://gist.github.com/9f42d5417d7382b66b60472705378a31>
- python38Packages.soundfile <https://gist.github.com/192bd64276925cb124ab9b8e2b0b4f5a> (python38Packages.pysoundfile)
- python38Packages.pytest-arraydiff <https://gist.github.com/48226b99333f54e78b3662950a8ba9e8>
- python38Packages.pytest-black <https://gist.github.com/43e614c5c08cc4a69b757ed0a87ecb1e>
- python38Packages.pytest-doctestplus <https://gist.github.com/908deb964d91b321aacb4b5d40fe7078>
- python38Packages.pytest-filter-subpackage <https://gist.github.com/9cc98ca964c1ec450daaafae26f2d2b0>
- python38Packages.pytest-mpl <https://gist.github.com/a66a89a3200b50bf34ada7808a3891b4>
- python38Packages.pytest-randomly <https://gist.github.com/ce25c827a88639ca6c053dfc083364ba>
- python38Packages.pytools <https://gist.github.com/8421cd1f2105d86739164e11c82b2652>
- python38Packages.pywavelets <https://gist.github.com/d36877f4800e76b87e2767d223451fd5>
- python38Packages.qimage2ndarray <https://gist.github.com/18d3eb36d48a4d99c9c9111101814f5c>
- python38Packages.reportlab <https://gist.github.com/1e5b4647705b93c6fbee3b9205fa6f21>
- python38Packages.rich <https://gist.github.com/09670bdc40767cafbcaace071ec24152>
- python38Packages.rtmixer <https://gist.github.com/672d510a383e44aa69014a1047d30378>
- python38Packages.shapely <https://gist.github.com/892f697726d216f2744452f37d0f3b71>
- python38Packages.smart_open <https://gist.github.com/999371c6d5c0da08f19b18752ee1cf36>
- python38Packages.sounddevice <https://gist.github.com/9f6e6dab8096a3a6a1762e30f4cdf3c1>
- python38Packages.spglib <https://gist.github.com/2a6d661fb311d78d7aabb542cf7e186f>
- python38Packages.tables <https://gist.github.com/2c80d01a3be124068585073b20247dc6>
- python38Packages.tempora <https://gist.github.com/17cb3b998d83f573f69aaac9253ff19c>
- python38Packages.tifffile <https://gist.github.com/2cc71e06e69b6865d1f148e385acd4f6>
- python38Packages.traits <https://gist.github.com/634d3134cf9f306ed6110d458a5daca6>
- python38Packages.uncertainties <https://gist.github.com/39515cf0e5640fccf1dc1f435f3e24d0>
- python39Packages.aiohttp <https://gist.github.com/7a23db984024397fdcd9434293aad98c>
- python39Packages.aiohttp-cors <https://gist.github.com/a5e90727eec128d0584d7fa280350050>
- python39Packages.backports_functools_lru_cache <https://gist.github.com/eb83624359de927933dde57c939dec36>
- python39Packages.black <https://gist.github.com/7fdd3a935b603a0ed7d6192e34de96f0>
- python39Packages.bokeh <https://gist.github.com/95f58b47d8604c13996f8f101d68bbae>
- python39Packages.bottleneck <https://gist.github.com/909a5dd12ad3036040be0de628d8895c>
- python39Packages.brotlipy <https://gist.github.com/9e410476ff3db5302ad9193117e61749>
- python39Packages.cheroot <https://gist.github.com/2d1f796f96a777980a1a7b33bf61fc8e>
- python39Packages.colorcet <https://gist.github.com/d8b1bb0c5186064562dd074033171f4e>
- python39Packages.construct <https://gist.github.com/28459a175d9dbc9fbd1d83a20791cfb3>
- python39Packages.emcee <https://gist.github.com/985ed1e5fdf500f565f43045af4a8aa4>
- python39Packages.fsspec <https://gist.github.com/71bff036fd8538048f5792cdd3f46a0c>
- python39Packages.google-api-core <https://gist.github.com/d36bada1b4c61c2a2588eef942176478>
- python39Packages.google-auth <https://gist.github.com/b5138a83cad15d466d882a7311e03083>
- python39Packages.google-auth-oauthlib <https://gist.github.com/b85dec01c82f89db647b74ca072c62b7>
- python39Packages.h5py <https://gist.github.com/70f5f15db4fca51f219035e4eb51ad25>
- python39Packages.httplib2 <https://gist.github.com/63510b2faee98baaa9ac0e9651eb3db7>
- python39Packages.httpretty <https://gist.github.com/637ebb35749c2fd03098d0ee667876b8>
- python39Packages.imagecodecs-lite <https://gist.github.com/15f2e19a66b968e587d26e2ee66a22be>
- python39Packages.imageio <https://gist.github.com/31cc84aba77ea674237bb14caf4b99fc>
- python39Packages.jaraco_collections <https://gist.github.com/0693d020c15ee3e02811e89c214744e4>
- python39Packages.jaraco_functools <https://gist.github.com/059c363384f7c5e20ab8b9d57afa8ae2>
- python39Packages.jaraco_text <https://gist.github.com/d0204af8bf8e37a71cbcb524579715b0>
- python39Packages.keras-applications <https://gist.github.com/129f08f8ee42cb39dc5d2f18ce71d2c9>
- python39Packages.matplotlib <https://gist.github.com/cedcd9f6c01e8a34208c829242e29605>
- python39Packages.monty <https://gist.github.com/e6f66df6c2c288cf0922295ac658bca9>
- python39Packages.nose-randomly <https://gist.github.com/1d8cdbf2c3a4a2d59db7abcfac6862d3>
- python39Packages.numexpr <https://gist.github.com/70ea7a7449bb02c5731cb5d48e03fccc>
- python39Packages.numpy <https://gist.github.com/40853e2eb9041a8a7b6711e58195d16b>
- python39Packages.oauth2client <https://gist.github.com/0e5b4d4d60068d74592d84b2e565ce68>
- python39Packages.pillow <https://gist.github.com/6df89d9324e50aa730d3f1632583e6f5>
- python39Packages.poetry <https://gist.github.com/99ef07ff4128b91bdfde0db0687de7bc>
- python39Packages.portend <https://gist.github.com/e9a6cadfd67147fa120e18b828972dce>
- python39Packages.pyerfa <https://gist.github.com/fe40d20f455d9f0124609c967a2d5fa7>
- python39Packages.pytest-arraydiff <https://gist.github.com/7e7498a4e00f48733ef63255bf89e5d1>
- python39Packages.pytest-black <https://gist.github.com/5a04363b7824c169d8b1075f16b40d09>
- python39Packages.pytest-doctestplus <https://gist.github.com/f9b8a536ab6e31e6dce7a97270d5ebaf>
- python39Packages.pytest-filter-subpackage <https://gist.github.com/f3cb704b9e1b7bea581243261b6e495f>
- python39Packages.pytest-mpl <https://gist.github.com/e8096ce0431a0c48abd4179eb4eca186>
- python39Packages.pytest-randomly <https://gist.github.com/ea582bf9deed1123f89478bbf19fb8e7>
- python39Packages.pytools <https://gist.github.com/c6fa866087d4a5e71c265761f6645942>
- python39Packages.pywavelets <https://gist.github.com/16c7cd5ad995011529afa2784b2b065d>
- python39Packages.reportlab <https://gist.github.com/c66f002771a24e0aaaed24a688747e1e>
- python39Packages.rich <https://gist.github.com/04aef81393df1853cc20c1bcf93cb179>
- python39Packages.shapely <https://gist.github.com/245ac26dd51439ad855aa4371cc80d35>
- python39Packages.spglib <https://gist.github.com/c84df1a22ee7fb655590dcc133b593c3>
- python39Packages.tables <https://gist.github.com/a177a1cb893d5fe7b724b5e2ae515df2>
- python39Packages.tempora <https://gist.github.com/e73f2536edc0d93fe71dace7ad5dbdb5>
- python39Packages.tifffile <https://gist.github.com/5c75c4425392df1fe1c2db57cb1f85bd>
- python39Packages.traits <https://gist.github.com/6a35031c58962ac055c4c81d28689d5c>
- python39Packages.uncertainties <https://gist.github.com/114868722d9162f35e29c71f2f6ae64a>
- qrupdate <https://gist.github.com/f61d8ab9717879112d5ae05655758295>

--------

Result of `nixpkgs-review pr 117004` at ccf5c6c2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  144 packages marked as broken and skipped:

- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- fractal
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome-podcasts
- ...

  2692 packages skipped due to time constraints:

- MIDIVisualizer
- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- almanah
- ...

  117 packages built successfully:

- arpack <https://gist.github.com/2d8a6d8e7df7258d2c035afe1c4c7e03>
- auditBlasHook
- black <https://gist.github.com/66270029a69af2f07ea3dcbf70238f37> (python38Packages.black)
- blas <https://gist.github.com/2232ee4494e14e76dff72c5a084e9510>
- csdp <https://gist.github.com/043932d33df0b736c4d357ca7e8d9b75>
- lapack <https://gist.github.com/9aabf1e35952295196d9dbab4ab3b548>
- openblas
- openblasCompat
- python38Packages.Rtree <https://gist.github.com/450044b43196bcf2c30e7aa0d9e03308>
- python38Packages.aiohttp <https://gist.github.com/d60abf7545cc78979571457dd3b9f486>
- python38Packages.aiohttp-cors <https://gist.github.com/699b9f078b773a2e3976bf944057050f>
- python38Packages.arrayqueues <https://gist.github.com/b8b9243b10c956241a5570631090a414>
- python38Packages.backports_functools_lru_cache <https://gist.github.com/c29164297c0b04e44de0b550cce2dacc>
- python38Packages.bokeh <https://gist.github.com/61a5424aa5eecce70df8326d6cdc1cea>
- python38Packages.boto <https://gist.github.com/fbcca6a8ad47b466fcd23e0e75bc0bca>
- python38Packages.bottleneck <https://gist.github.com/adb0a0b48cf72952547eda7c81f05eb4>
- python38Packages.brotlipy <https://gist.github.com/377d39faf9a13ee381d24e989adafac0>
- python38Packages.cheroot <https://gist.github.com/004c9fb9a38fab8cd48c4387535c84a3>
- python38Packages.colorcet <https://gist.github.com/d4fb6d6bb4ade21bec887c9430bee14f>
- python38Packages.colorspacious <https://gist.github.com/a3f67b8cd837aaa365829552e340c306>
- python38Packages.construct <https://gist.github.com/41a0afb93dcdcdba27be103dcd525b4d>
- python38Packages.datashape <https://gist.github.com/470b97f2bd9d607f0360089844bdd076>
- python38Packages.emcee <https://gist.github.com/c3bf9ef9ee0e7e9edff3ad09404af2c5>
- python38Packages.fsspec <https://gist.github.com/cb0b4c86bc3cd97133ccc96c67ddfc0c>
- python38Packages.google-api-core <https://gist.github.com/fc0af63ab333fac85771fda972b3502f>
- python38Packages.google-auth <https://gist.github.com/4a735edbad8e839c0a5a5944b2a03d45>
- python38Packages.google-auth-oauthlib <https://gist.github.com/9312fc74380a6efdfd506f29d7c40269>
- python38Packages.httplib2 <https://gist.github.com/4d7db281f4104d41fc06fdc1b832c715>
- python38Packages.httpretty <https://gist.github.com/6bebd9052f402a39515004b9acc71509>
- python38Packages.imagecodecs-lite <https://gist.github.com/0bba1c097ed71b1d5e90d1a131e140c1>
- python38Packages.imageio <https://gist.github.com/b422595ee764f8440beaff1ea58e7bcb>
- python38Packages.jaraco_collections <https://gist.github.com/2e12581e4b28fc4ab1864103d9b71541>
- python38Packages.jaraco_functools <https://gist.github.com/a0a150e3c4c35092bcb14925f5bc59e4>
- python38Packages.jaraco_text <https://gist.github.com/3a4c183eb69059de230cc225d74b089a>
- python38Packages.matplotlib <https://gist.github.com/e7164970b824fc2a4ed2945cdbb03b69>
- python38Packages.monty <https://gist.github.com/bb082ca32e84d46d4e0e9bfe9fae08ca>
- python38Packages.nose-randomly <https://gist.github.com/fda29fb4fda49eb29de2cd236208e6cc>
- python38Packages.numba <https://gist.github.com/69e81fb08b8e59bc7472186a3e9e9817>
- python38Packages.numexpr <https://gist.github.com/79db04a61c177a76e59c54f8e45c9f39>
- python38Packages.numpy <https://gist.github.com/1c3d42bbac7a90c65b543b9177336a1e>
- python38Packages.oauth2client <https://gist.github.com/1f977b30872183b265ee2be2ab0adb6d>
- python38Packages.pillow <https://gist.github.com/f510a686333bd1422eb25e5ece1b1966>
- python38Packages.poetry <https://gist.github.com/37453b8c04f4dfdd01c5128c0bd240a3>
- python38Packages.portend <https://gist.github.com/e0262384811f6c872e6706a2d1d94073>
- python38Packages.pybigwig <https://gist.github.com/7f3763c5d5cbd8322bc5fb1fb4cf08a7>
- python38Packages.pyerfa <https://gist.github.com/c9ce00e6b2564301d4225436db98cee6>
- python38Packages.pyls-black <https://gist.github.com/1cd34317615d5eaa8f82aaaf376e1b46>
- python38Packages.pyopengl <https://gist.github.com/73fb37376131d801de9e404f61679aa5>
- python38Packages.pyrr <https://gist.github.com/824e0eb21e4c60bb5313237d65ca87c5>
- python38Packages.pytest-arraydiff <https://gist.github.com/69e51a03cb33ac544b8d34074940a78a>
- python38Packages.pytest-black <https://gist.github.com/f2056b91bddffc8cb11a8edb86dc18f3>
- python38Packages.pytest-doctestplus <https://gist.github.com/c0ac914bec38efaa072bbc9254452322>
- python38Packages.pytest-filter-subpackage <https://gist.github.com/2edb49ed35c7771a8e280432b4149738>
- python38Packages.pytest-mpl <https://gist.github.com/aa0fbc314b49e004740573a47e075a99>
- python38Packages.pytest-randomly <https://gist.github.com/8bc540d1b45d2d798afe4b7be402f055>
- python38Packages.pytools <https://gist.github.com/2d5c371f82fbe57ad2c262087b5b4981>
- python38Packages.qimage2ndarray <https://gist.github.com/595d41bfd2d334a58c2c7dc2174d92e8>
- python38Packages.reportlab <https://gist.github.com/d3dccd119157fecde6b1f4d6e46c3f7e>
- python38Packages.rich <https://gist.github.com/b1830a73825f9919b1f8ad3371d5d380>
- python38Packages.rtmixer <https://gist.github.com/19314323f839eb83923f43071c509c0f>
- python38Packages.shapely <https://gist.github.com/97b7bcdfe063f54828c90e2ea1b7cac3>
- python38Packages.smart_open <https://gist.github.com/f32236569ba0bbdbc7d1c6d617a3a5de>
- python38Packages.sounddevice <https://gist.github.com/c9a3f5f3d3c2fc8d736f2d089564dca4>
- python38Packages.spglib <https://gist.github.com/20b438b3597a0a8b6fb036606359ae3c>
- python38Packages.tables <https://gist.github.com/88edec9f70e976df7f813ea15ac5b4bb>
- python38Packages.tempora <https://gist.github.com/22e88ea97523cea956edc69b16ee5348>
- python38Packages.tifffile <https://gist.github.com/28a888b8aa3c4260393733eba64fb6c5>
- python38Packages.traits <https://gist.github.com/7c0a4cd0507f9962638ce67412f5d66d>
- python38Packages.uncertainties <https://gist.github.com/8289c093f0a3b5517048de9af743eaad>
- python39Packages.aiohttp <https://gist.github.com/8bc7b9ea983d036c3f17186a3a5d0345>
- python39Packages.aiohttp-cors <https://gist.github.com/0805d98ff89c6321894642c1b15e849d>
- python39Packages.backports_functools_lru_cache <https://gist.github.com/95098e7c8dae3837c24ac966fe02b1ea>
- python39Packages.black <https://gist.github.com/fe50563df0b1b6eef9a0533659ea4151>
- python39Packages.bokeh <https://gist.github.com/5278de22f18d72ae49b623b4a4903474>
- python39Packages.bottleneck <https://gist.github.com/c4062812387b545a47e184f344a8955f>
- python39Packages.brotlipy <https://gist.github.com/23a43037a8643a7cab0ed64af8a371be>
- python39Packages.colorcet <https://gist.github.com/f1aed11c4270086f9c1003e596edd23d>
- python39Packages.construct <https://gist.github.com/56ac07ba9dc67ca38432e9e54662b6b6>
- python39Packages.emcee <https://gist.github.com/4f46aff2b65b366ca7bc7bf8f5e4f97b>
- python39Packages.fsspec <https://gist.github.com/319f95663d5c4a08903e0e2eaa28d4ac>
- python39Packages.google-api-core <https://gist.github.com/7488c785c1c2a364067aeefe703581e5>
- python39Packages.google-auth <https://gist.github.com/cd60aefc945f6a74b115532a406617a6>
- python39Packages.google-auth-oauthlib <https://gist.github.com/a3371fe5d78a912ae8af31da2d8093d3>
- python39Packages.httplib2 <https://gist.github.com/b84d59c03bef5b907efc5f7076abd53b>
- python39Packages.httpretty <https://gist.github.com/47d17312e18aef4b3d0ab4805a1c9551>
- python39Packages.imagecodecs-lite <https://gist.github.com/e203eb73470170bcf0e01ba040405c2c>
- python39Packages.jaraco_collections <https://gist.github.com/1bc9235b0edcbdcfe0026bcec9d2fe21>
- python39Packages.jaraco_functools <https://gist.github.com/c3aa2753d634cb433a16a5a2a20043c0>
- python39Packages.jaraco_text <https://gist.github.com/0c7abb605cc4b181ac3c155d01f90207>
- python39Packages.matplotlib <https://gist.github.com/f7bf2447beef2cac7d8c743ea38a3c59>
- python39Packages.monty <https://gist.github.com/f9190311c37985c2d8d9d59e2e00c74e>
- python39Packages.nose-randomly <https://gist.github.com/73132a2442a9642ea98b79362ff47f99>
- python39Packages.numexpr <https://gist.github.com/aebaf70b91a6f45dbdf6ec1e463810db>
- python39Packages.numpy <https://gist.github.com/5beebef19135d5d1f099642ccbefc9bc>
- python39Packages.oauth2client <https://gist.github.com/471bb859dfe992c3636705a7762ab993>
- python39Packages.pillow <https://gist.github.com/a6e1934a4b84ac3e2e181988d79c3ce8>
- python39Packages.poetry <https://gist.github.com/fe243bfc708a808d051d6e460cc73d96>
- python39Packages.portend <https://gist.github.com/98c2908b29f491837996b9b0178761be>
- python39Packages.pyerfa <https://gist.github.com/299279d559a26eee6ad1d9a578fabfab>
- python39Packages.pytest-arraydiff <https://gist.github.com/21df89150d955cc45739d5864df47f08>
- python39Packages.pytest-black <https://gist.github.com/50f72270c63c2b05c459f6e666fcc000>
- python39Packages.pytest-doctestplus <https://gist.github.com/6aec3bb6dc92f6e44f8201f5c2abaab0>
- python39Packages.pytest-filter-subpackage <https://gist.github.com/8efb21e480ded8c6205483f0941d3850>
- python39Packages.pytest-mpl <https://gist.github.com/bfd525814506d341acffffd34c7698c8>
- python39Packages.pytest-randomly <https://gist.github.com/64f73923e8d588d07ed640a455ecd366>
- python39Packages.pytools <https://gist.github.com/c752460632540c5bfc419e60b1f65ec2>
- python39Packages.rich <https://gist.github.com/02869260e6e4ba6155a22a0380d0615e>
- python39Packages.shapely <https://gist.github.com/05d9ab05667d2a2e9178dcefd4198426>
- python39Packages.spglib <https://gist.github.com/d3c8868a2dfad67e776ecd4726eb1af7>
- python39Packages.tables <https://gist.github.com/fb4dd4d23d53381f239f8b26f2f0fac3>
- python39Packages.tempora <https://gist.github.com/e19adcd458d0ca32f8e4e513d286e3fb>
- python39Packages.tifffile <https://gist.github.com/f57cc9e7da4657b7db9295826c63b9cb>
- python39Packages.traits <https://gist.github.com/8632817d965ae793d6085cbb87aa5092>
- python39Packages.uncertainties <https://gist.github.com/1011abd321d2bb3b593abf82fde17d97>
- qrupdate <https://gist.github.com/d8dfd5d01808d0a7613ec6f01edfc9dc>
- suitesparse <https://gist.github.com/a6bde8bfe70dd6e686522ec933d1281d> (suitesparse_5_3)
- sundials <https://gist.github.com/b7e53b21aef338a8a540d27d41cbb091>
