From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: Unable to connect to GOG.com Please check you internet connection
Date: Mon, 16 Nov 2020 21:22:01 +0000
Message-ID: <103996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103996
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Internet connection works. Even in WINE when trying it with Internet Explorer. But GOG installer tells me it doesn't.
Wine outputs this to terminal:

```
[nix-shell:~]$ wine ~/Downloads/GOG_Galaxy_Teleglitch_Die_More_Edition.exe 
0009:fixme:urlmon:InternetBindInfo_GetBindString not supported string type 20
002a:err:winediag:SECUR32_initNTLMSP ntlm_auth was not found or is outdated. Make sure that ntlm_auth >= 3.0.25 is in your path. Usually, you can find it in the winbind package of your distribution.
```

I am on latest NixOS. I didn't find winbind in NixPkgs. Any idea what needs to be done? Wine installed in system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103996
