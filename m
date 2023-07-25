From: "exyi" <exyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.prometheus.exporters.collectd.collectdBinary.authFile` doesn't work
Date: Tue, 25 Jul 2023 10:43:03 +0000
Message-ID: <245364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245364
X-GitHub-Login: exyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`services.prometheus.exporters.collectd.collectdBinary.authFile` option does not affect anything. The config option is unused by the code.

### Steps To Reproduce

Use `services.prometheus.exporters.collectd.collectdBinary.authFile = "some-file"`. It does not use the file.

### Expected behavior

It should add `-collectd.auth-file` to the collectd executable. Alternatively, the option should be removed

### Additional context

#75884 was an unsuccessful  attempt to fix it

### Notify maintainers

@WilliButz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245364
