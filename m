From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Wed, 06 Oct 2021 12:26:04 +0000
Message-ID: <140666.c936138157@nixpkgs.nixlore.dev>
In-Reply-To: <140666@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#issuecomment-936138157
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I get this correctly, the passthru stuff should be added to each networkmanager package?

Yes, I would imagine something like

```
passthru = {
  networkManagerVpnPlugInName = "nm-strongswan-service";
};
```

And the module would link those files.

> Shouldn't this be an attrset? That way you can override specific packages.

That would be nice but I have not seen any standard for this to emerge so far. I think @Infinisil was considering one?
