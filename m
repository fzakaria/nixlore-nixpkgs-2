From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Wed, 03 Mar 2021 09:12:53 +0000
Message-ID: <114737.c789561240@nixpkgs.nixlore.dev>
In-Reply-To: <114737@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#issuecomment-789561240
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up for reviewers: 964ee25fed6772b955f6d5d603bbf9a4a8385e2a adds limits and oomscore for the containerd systemd-service. Personally, I feel `infinity` is quite aggressive here; that is nonetheless what upstream "recommends" (https://github.com/containerd/containerd/blob/master/containerd.service#L29-L37). Feedback would be much appreciated here.
