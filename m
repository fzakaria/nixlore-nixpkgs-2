From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPv6LinkLocalAddressGenerationMode option is not supported in networkConfig section
Date: Thu, 03 Nov 2022 21:31:32 +0000
Message-ID: <199407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199407
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
        networkConfig = {
           IPv6LinkLocalAddressGenerationMode = "random";
         };
```

```
trace: Systemd Network has extra fields [IPv6LinkLocalAddressGenerationMode].
trace: Systemd Network has extra fields [IPv6LinkLocalAddressGenerationMode].
error: A definition for option `systemd.network.networks."81-name".networkConfig' is not of type `attribute set of (systemd option)'.
```

This option is documented [here](https://www.freedesktop.org/software/systemd/man/systemd.network.html#IPv6LinkLocalAddressGenerationMode=)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199407
