From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Thu, 12 Oct 2023 17:50:27 +0000
Message-ID: <217428.c1760091326@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#issuecomment-1760091326
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick note I've discovered working through https://github.com/NixOS/nixpkgs/pull/260267/ -- emscripten will now need access to emscripten's node_modules folder as well, so it can run `acorn-optimizer.js` during some of its passes.
