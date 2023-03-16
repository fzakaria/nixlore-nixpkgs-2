From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdfstudio2022
Date: Thu, 16 Mar 2023 17:03:00 +0000
Message-ID: <221513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221513
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: cannot download PDFStudio_v2022_1_3_linux64.deb from any mirror
error: builder for '/nix/store/bll99al6sgycnk2lwkbybmgxbq6rsrad-PDFStudio_v2022_1_3_linux64.deb.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://download.qoppa.com/pdfstudio/v2022/PDFStudio_v2022_1_3_linux64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   330    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download PDFStudio_v2022_1_3_linux64.deb from any mirror
       For full logs, run 'nix log /nix/store/bll99al6sgycnk2lwkbybmgxbq6rsrad-PDFStudio_v2022_1_3_linux64.deb.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221513
