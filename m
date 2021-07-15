From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.2.1, nixos/prometheus-buildkite-agent-exporter: init
Date: Thu, 15 Jul 2021 18:21:19 +0000
Message-ID: <130291.c880915722@nixpkgs.nixlore.dev>
In-Reply-To: <130291@nixpkgs.nixlore.dev>
References: <130291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130291#issuecomment-880915722
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft because `BUILDKITE_AGENT_TOKEN` doesn't work for the metrics tool, only the lambda tool. We don't want to leak the file in argv, so that's the only way forward. Issue filed upstream: https://github.com/buildkite/buildkite-agent-metrics/issues/115.
