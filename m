From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages: failed to build ndk 23.0.7272597-rc3
Date: Mon, 21 Jun 2021 03:04:28 +0000
Message-ID: <126910.c864688828@nixpkgs.nixlore.dev>
In-Reply-To: <126910@nixpkgs.nixlore.dev>
References: <126910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126910#issuecomment-864688828
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply. I have an additional question: what's the difference between `ndk` and `ndk-bundle`? It seems that for the same ndk version, their download urls are exactly the same, whereas the extracted paths are different. I want to use `23.0.7421159-rc5` in my Android project, but the corresponding section only appears in `ndk` instead of `ndk-bundle`, so I can't write `ndkVersion = 23.0.7421159-rc5`. My workaround is to modify the `repo.json`, copying the entire section from `ndk` to `ndk-bundle`: https://github.com/berberman/nixpkgs/commit/43af7a9fba97e51ef23ea0eab9359b51892ef7cc It works for me, but I'm not sure why I have to do this...
