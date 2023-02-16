From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `authenticator-4.1.6`
Date: Thu, 16 Feb 2023 14:11:25 +0000
Message-ID: <216020.c1433149380@nixpkgs.nixlore.dev>
In-Reply-To: <216020@nixpkgs.nixlore.dev>
References: <216020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216020#issuecomment-1433149380
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authenticator now builds successfully again but crashes when launching:

> thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/authenticator-4.1.6-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
