From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Markdown to Docbook pandoc conversion loses information about language in fenced code block
Date: Thu, 03 Jun 2021 15:04:15 +0000
Message-ID: <125511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125511
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using Pandoc to convert our Markdown documentation to Docbook, and the fenced code blocks all get converted to have the language as bash like:
```xml
<programlisting language="bash">
environment.systemPackages = [
  rustc
  cargo
];
</programlisting>
```
I haven't looked into it yet, but it seems like a bug with Pandoc or with how we are configuring it.

cc @andir @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125511
