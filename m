From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] last: 1178 -> 1179
Date: Mon, 22 Feb 2021 01:28:18 +0000
Message-ID: <113947.r594912276@nixpkgs.nixlore.dev>
In-Reply-To: <113947@nixpkgs.nixlore.dev>
References: <113947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113947#pullrequestreview-594912276
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change LGTM

Builds, seem to work

```
[nix-shell:~/.cache/nixpkgs-review/pr-113947]$ last
root     tty1                          Sun Feb 21 21:55 - 21:56  (00:00)
davidak  tty7         :0               Wed Feb 10 04:52   still logged in
davidak  :0                            Wed Feb 10 04:52   still logged in
reboot   system boot  5.10.13          Wed Feb 10 04:52   still running

[nix-shell:~/.cache/nixpkgs-review/pr-113947]$ tebreak
usage: tebreak [-h] -b BAM -r BWAREF [-p PROCESSES] [-c CHUNKS] -i INSLIB_FASTA [--interval_bed INTERVAL_BED] [-d DISCO_TARGET] [-m MASK] [-o OUT] [-u USE_PICKLE] [--minMWP MINMWP] [--min_minclip MIN_MINCLIP] [--min_maxclip MIN_MAXCLIP]
               [--min_sr_per_break MIN_SR_PER_BREAK] [--min_consensus_score MIN_CONSENSUS_SCORE] [--skip_chroms SKIP_CHROMS] [--min_chr_len MIN_CHR_LEN] [--max_ins_reads MAX_INS_READS] [--min_split_reads MIN_SPLIT_READS]
               [--min_prox_mapq MIN_PROX_MAPQ] [--max_N_consensus MAX_N_CONSENSUS] [--exclude_bam EXCLUDE_BAM] [--exclude_readgroup EXCLUDE_READGROUP] [--max_bam_count MAX_BAM_COUNT] [--map_tabix MAP_TABIX]
               [--min_mappability MIN_MAPPABILITY] [--max_disc_fetch MAX_DISC_FETCH] [--min_disc_reads MIN_DISC_READS] [--sr_density SR_DENSITY] [--min_ins_match MIN_INS_MATCH] [--min_ref_match MIN_REF_MATCH] [--min_cons_len MIN_CONS_LEN]
               [--ignore_filters] [-a ANNOTATION_TABIX] [--refoutdir REFOUTDIR] [--use_rg] [--keep_all_tmp_bams] [--unmapped] [--usecachedLAST] [--uuid_list UUID_LIST] [--callmuts] [--nogeno] [--skip_orient_fix] [--tmpdir TMPDIR]
               [--pickle PICKLE] [--detail_out DETAIL_OUT] [--disc_out DISC_OUT] [--disc_only] [--rescue_asm] [--skipshm] [--debug]
tebreak: error: the following arguments are required: -b/--bam, -r/--bwaref, -i/--inslib_fasta
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
