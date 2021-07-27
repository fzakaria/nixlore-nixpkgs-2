From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Electron
Date: Tue, 27 Jul 2021 09:43:00 +0000
Message-ID: <131642.c887368858@nixpkgs.nixlore.dev>
In-Reply-To: <131642@nixpkgs.nixlore.dev>
References: <131642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131642#issuecomment-887368858
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.electronjs.org/docs/tutorial/security#security-is-everyones-responsibility:
>Keep your application up-to-date with the latest Electron framework release. When releasing your product, you’re also shipping a bundle composed of Electron, Chromium shared library and Node.js. Vulnerabilities affecting these components may impact the security of your application. By updating Electron to the latest version, you ensure that critical vulnerabilities (such as nodeIntegration bypasses) are already patched and cannot be exploited in your application.

Electron does not properly publish security advisories. I add the security label whenever I identify a vulnerability that is clearly present. It cannot be assumed that this update does not include a security fix.
