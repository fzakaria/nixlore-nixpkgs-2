From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: Can not find versions shadowed by derivations
Date: Thu, 11 Aug 2022 15:50:55 +0000
Message-ID: <184965.c1212174118@nixpkgs.nixlore.dev>
In-Reply-To: <184965@nixpkgs.nixlore.dev>
References: <184965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184965#issuecomment-1212174118
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That got me further, but now I get:
```
20% building 24/76 modules 52 active /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/babel-loader/lib/index.js??ref--5!/build/source/src/vector/platform/WebPlatform.tsModuleNotFoundError: Module not found: Error: Can't resolve '../modules' in '/build/source/src/vector'wz4k8s5-element-web-modules-1.11.2/node_modules/katex/dist/katex.css 0ix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/katex/dist/katex.cssstom/css/dark-custom.pcssK2K39m
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/webpack/lib/Compilation.js:925:10
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/webpack/lib/NormalModuleFactory.js:401:22
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/webpack/lib/NormalModuleFactory.js:130:21
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/webpack/lib/NormalModuleFactory.js:224:22
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/neo-async/async.js:2830:7
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/neo-async/async.js:6877:13
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/webpack/lib/NormalModuleFactory.js:214:25
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:213:14
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:285:5
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:15:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/UnsafeCachePlugin.js:44:7
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:285:5
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:15:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:285:5
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:27:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/DescriptionFilePlugin.js:67:43
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:285:5
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:16:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/RootPlugin.js:37:38
    at _next44 (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:8:1)
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:31:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:285:5
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:27:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/DescriptionFilePlugin.js:67:43
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:285:5
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:16:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/Resolver.js:285:5
    at eval (eval at create (/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:15:1)
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/DirectoryExistsPlugin.js:27:15
    at /nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/enhanced-resolve/lib/CachedInputFileSystem.js:85:15
resolve '../modules' in '/build/source/src/vector'
  using description file: /build/source/package.json (relative path: ./src/vector)
    Field 'matrix_src_browser' doesn't contain a valid alias configuration
    Field 'browser' doesn't contain a valid alias configuration
    using description file: /build/source/package.json (relative path: ./src/modules)
      no extension
        Field 'matrix_src_browser' doesn't contain a valid alias configuration
        Field 'browser' doesn't contain a valid alias configuration
        /build/source/src/modules doesn't exist
      .js
        Field 'matrix_src_browser' doesn't contain a valid alias configuration
        Field 'browser' doesn't contain a valid alias configuration
        /build/source/src/modules.js doesn't exist
      .json
        Field 'matrix_src_browser' doesn't contain a valid alias configuration
        Field 'browser' doesn't contain a valid alias configuration
        /build/source/src/modules.json doesn't exist
      .ts
        Field 'matrix_src_browser' doesn't contain a valid alias configuration
        Field 'browser' doesn't contain a valid alias configuration
        /build/source/src/modules.ts doesn't exist
      .tsx
        Field 'matrix_src_browser' doesn't contain a valid alias configuration
        Field 'browser' doesn't contain a valid alias configuration
        /build/source/src/modules.tsx doesn't exist
      as directory
        /build/source/src/modules doesn't exist
70% building 2030/2030 modules 0 activeerror Command failed with exit code 1.es-1.11.2/node_modules/css-loader/dist/cjs.js??ref--7-1!/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/postcss-loader/src/index.js??postcss!/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/matrix-react-sdk/res/themes/legacy-dark/css/legacy-dark.pcss 0s5-element-web-modules-1.11.2/node_modules/matrix-react-sdk/res/themes/legacy-dark/css/legacy-dark.pcssss
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error: builder for '/nix/store/i4iakmb3l39aim2a1s8cl1jf24zrbf9j-element-web-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >         Field 'browser' doesn't contain a valid alias configuration
       >         /build/source/src/modules.ts doesn't exist
       >       .tsx
       >         Field 'matrix_src_browser' doesn't contain a valid alias configuration
       >         Field 'browser' doesn't contain a valid alias configuration
       >         /build/source/src/modules.tsx doesn't exist
       >       as directory
       >         /build/source/src/modules doesn't exist
       > 70% building 2030/2030 modules 0 activeerror Command failed with exit code 1.es-1.11.2/node_modules/css-loader/dist/cjs.js??ref--7-1!/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/postcss-loader/src/index.js??postcss!/nix/store/mhm6sbsl9mpknx8simv154cs1wz4k8s5-element-web-modules-1.11.2/node_modules/matrix-react-sdk/res/themes/legacy-dark/css/legacy-dark.pcss 0s5-element-web-modules-1.11.2/node_modules/matrix-react-sdk/res/themes/legacy-dark/css/legacy-dark.pcssss
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/i4iakmb3l39aim2a1s8cl1jf24zrbf9j-element-web-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/sygb59flmsmban7w3vcv5nmpp047k7p9-element-desktop-1.11.2.drv' failed to build
```
