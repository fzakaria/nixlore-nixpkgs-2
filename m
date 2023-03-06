From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_swt:_4.5=E2=86=92_4.33?=
Date: Mon, 06 Mar 2023 00:42:57 +0000
Message-ID: <219771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219771
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: swt
- Latest released version: 4.33

- Current version on the unstable channel: 4.5
- Current version on the stable/release channel: 4.5

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Link to upstream download page: https://download.eclipse.org/eclipse/downloads/index.html#Latest_Release

**Notify maintainers**

-----

Note for maintainers: Please tag this issue in your PR.

The swt package (which dates from 2015) no longer works with Gtk2 shipped in NixPkgs as it 21 point releases behind being current:
```
***WARNING: GTK+ version too new (major mismatch)
***WARNING: SWT requires GTK 2.18.0
***WARNING: Detected: 2.24.33
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219771
