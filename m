From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Sun, 22 Jan 2023 17:04:04 +0000
Message-ID: <201562.c1399544266@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1399544266
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to make the changes to use Nixpkgs libraries but I think importing system libraries isn't supported by the project ([osquery/osquery#6286](https://github.com/osquery/osquery/issues/6286)) and I'm not experienced enough with CMake projects to make the necessary changes in a timely fashion. Is using the Nixpkgs libraries a blocker to merging this package?

Hm, what kind of consequences does this have in terms of usability of this package or what kind of system libraries does that use when it does not use the nixpkgs' ones? If those are not dealbreaker to use this piece of software, I would argue this is completely fine, we can always revisit the package once they have the feature.
