From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix: SMTPS should be supported by direct configuration options in nixos postfix module
Date: Sat, 27 Jun 2020 21:16:27 +0000
Message-ID: <91690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91690
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# SMTPS should be available for end user clients to send mails

[RFC 8314](https://tools.ietf.org/html/rfc8314) suggests that SMTP over TLS on port 465
should be preferred by end user clients over STARTTLS for submitting mails.

So let's support this with direct configuration options in nixos.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91690
