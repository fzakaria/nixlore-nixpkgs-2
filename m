From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dangerzone (convert potentially dangerous documents/images to safe PDFs)
Date: Sun, 04 Sep 2022 18:55:02 +0000
Message-ID: <189761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189761
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Dangerzone works like this: You give it a document that you don't know if you can trust (for example, an email attachment). Inside of a sandbox, Dangerzone converts the document to a PDF (if it isn't already one), and then converts the PDF into raw pixel data: a huge list of of RGB color values for each page. Then, in a separate sandbox, Dangerzone takes this pixel data and converts it back into a PDF.

**Metadata**

* homepage URL: https://dangerzone.rocks/#downloads
* source URL: https://github.com/freedomofpress/dangerzone
* license: [mit](https://github.com/freedomofpress/dangerzone/blob/main/LICENSE)
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189761
