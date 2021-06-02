From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Wed, 02 Jun 2021 21:06:28 +0000
Message-ID: <116646.c853382781@nixpkgs.nixlore.dev>
In-Reply-To: <116646@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#issuecomment-853382781
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to test this a few days ago using `nixpkgs-review` but it was even worse than I thought and I ran out of disk space too quickly. At least 21 builds still succeed and all of the failures where unrelated:
```
1093 packages updated:
[...]
21 packages built:
Sylk _1password-gui appgate-sdp asymptote atom avocode azuredatastudio bat-extras.prettybat bitwarden blur-effect brave cardboard ccls clangAnalyzer clang-tools google-cloud-cpp libGL_driver lldb lldb_11 mesa mycrypto
```

Let's test this on `staging` due to the lack of a dedicated Hydra jobset and to avoid that `llvmPackages_latest` remains outdated. I guess it should be (mostly) fine but please ping me / this thread if you notice any issues.
