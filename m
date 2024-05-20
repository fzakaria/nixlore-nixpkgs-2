From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: 2.6.1 -> 3.0.6
Date: Mon, 20 May 2024 16:47:09 +0000
Message-ID: <260523.c2120821207@nixpkgs.nixlore.dev>
In-Reply-To: <260523@nixpkgs.nixlore.dev>
References: <260523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260523#issuecomment-2120821207
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite a few error messages, this build is working well:
```console
$ result/bin/notesnook
App ready. Opening window.
https protocol inteception "successful"
Intercepting request: https://app.notesnook.com/
Intercepting request: https://app.notesnook.com/assets/index-5487ecfe.js
Intercepting request: https://app.notesnook.com/assets/task-scheduler.worker-7f63a689.js
Intercepting request: https://app.notesnook.com/assets/key-store-9199cfea7896.js
Intercepting request: https://app.notesnook.com/assets/app-e48854ed42f1.js
Intercepting request: https://app.notesnook.com/assets/db-99789b697cfc.js
Intercepting request: https://app.notesnook.com/assets/analytics-bd0e5c580e0a.js
Intercepting request: https://app.notesnook.com/assets/db-d587b498ba75.css
Intercepting request: https://app.notesnook.com/assets/use-database-6dfb777cecb6.js
Intercepting request: https://app.notesnook.com/assets/app-e5ca170c83e3.css
Intercepting request: https://app.notesnook.com/assets/use-persistent-state-cf301c3f3b0a.js
Intercepting request: https://app.notesnook.com/assets/index-466c236706f5.js
Intercepting request: https://app.notesnook.com/assets/index-cb4b4f18f1cf.js
Intercepting request: https://app.notesnook.com/assets/multi-select-8a36efdd30e9.js
Intercepting request: https://app.notesnook.com/assets/index-9638b04a6b06.js
Intercepting request: https://app.notesnook.com/assets/body-28e2eb1f10ff.js
Intercepting request: https://app.notesnook.com/assets/use-resolved-item-7b1d81350ae6.js
Intercepting request: https://app.notesnook.com/assets/UncontrolledTreeEnvironment-cbb84f3479cb.js
Intercepting request: https://app.notesnook.com/assets/app-3f27af00b3df.css
Intercepting request: https://app.notesnook.com/assets/app-lock-ea01d2ada7f7.js
Intercepting request: https://app.notesnook.com/assets/network-check.worker-ec77ce20.js
Intercepting request: https://app.notesnook.com/assets/open-sans-v34-vietnamese_latin-ext_latin_hebrew_greek-ext_greek_cyrillic-ext_cyrillic-regular-52a27a6a1c18.woff2
APPIMAGE env is not defined, current application is not an AppImage
Intercepting request: https://app.notesnook.com/assets/fs-20d60f344c28.js
Intercepting request: https://app.notesnook.com/assets/FileSaver.min-1f3089a84d2e.js
Intercepting request: https://app.notesnook.com/assets/compressor-f92e6ebbc4f8.js
Intercepting request: https://app.notesnook.com/assets/opfs.worker-e1613298.js
Intercepting request: https://app.notesnook.com/assets/index-5a81cd9507a0.js
Intercepting request: https://app.notesnook.com/assets/app-effects-0d50ca6ab76c.js
Intercepting request: https://app.notesnook.com/assets/onboarding-dialog-45a38f1021f7.js
Intercepting request: https://app.notesnook.com/assets/nomad-dbfb9b7b7932.js
Intercepting request: https://app.notesnook.com/assets/index-acd8e02cc9fb.js
Intercepting request: https://app.notesnook.com/assets/resolved-item-13c18985c4b2.js
Intercepting request: https://app.notesnook.com/assets/index-deebcd21091b.js
Intercepting request: https://app.notesnook.com/assets/content-block-560d52648eae.js
Intercepting request: https://app.notesnook.com/assets/index-47e94e793a53.js
Intercepting request: https://app.notesnook.com/assets/index-e45f95f1791d.css
Intercepting request: https://app.notesnook.com/assets/open-sans-v34-vietnamese_latin-ext_latin_hebrew_greek-ext_greek_cyrillic-ext_cyrillic-600-0240d31750de.woff2
Intercepting request: https://app.notesnook.com/assets/feature-dialog-94eb9ffe7abb.js
[9398:0520/134027.953577:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[9398:0520/134027.968920:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[9398:0520/134027.970884:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```
![image](https://github.com/NixOS/nixpkgs/assets/394089/d8935e99-84ca-4caf-964f-e008ac544cd7)
